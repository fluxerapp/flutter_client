#include "my_application.h"

#include <dlfcn.h>
#include <flutter_linux/flutter_linux.h>
#include <malloc.h>
#include <string.h>

#include "flutter/generated_plugin_registrant.h"
#include "launcher_badge.h"

// Passed by relaunchDesktopApp in
// lib/core/desktop/window/desktop_relaunch.dart.
static constexpr char kRelaunchArgument[] = "--relaunch";
static constexpr guint kRelaunchWaitSeconds = 30;
static constexpr char kLinuxRuntimeChannel[] =
    "com.fluxer.oxygen/linux_runtime";

struct _MyApplication {
  GtkApplication parent_instance;
  char** dart_entrypoint_arguments;
  // Released only after g_application_run() returns. Disposing the engine
  // while the main loop still runs can leave an FlTaskRunner timeout source
  // that fires on the freed runner:
  // https://github.com/flutter/flutter/issues/193742
  FlEngine* engine;
  FlView* view;
  FlMethodChannel* runtime_channel;
  gboolean webview_plugin_loaded;
};

G_DEFINE_TYPE(MyApplication, my_application, GTK_TYPE_APPLICATION)

static gboolean launched_at_login(MyApplication* self) {
  if (self->dart_entrypoint_arguments == nullptr) {
    return FALSE;
  }
  return g_strv_contains(
      const_cast<const gchar* const*>(self->dart_entrypoint_arguments),
      "--autostart");
}

static gboolean uses_native_title_bar() {
  g_autofree gchar* path =
      g_build_filename(g_get_user_data_dir(), APPLICATION_ID,
                       "shared_preferences.json", nullptr);
  g_autofree gchar* contents = nullptr;
  if (!g_file_get_contents(path, &contents, nullptr, nullptr)) {
    return FALSE;
  }
  return strstr(contents,
                "\"flutter.desktop_use_native_title_bar\":true") != nullptr;
}

static void first_frame_cb(MyApplication* self, FlView* view) {
  if (launched_at_login(self)) {
    return;
  }
  gtk_widget_show(gtk_widget_get_toplevel(GTK_WIDGET(view)));
}

static void set_window_icon(GtkWindow* window) {
  g_autofree gchar* exe_path = g_file_read_link("/proc/self/exe", nullptr);
  if (exe_path != nullptr) {
    g_autofree gchar* exe_dir = g_path_get_dirname(exe_path);
    g_autofree gchar* icon_path =
        g_build_filename(exe_dir, "data", "app_icon.png", nullptr);
    if (gtk_window_set_icon_from_file(window, icon_path, nullptr)) {
      return;
    }
  }
  gtk_window_set_icon_name(window, APPLICATION_ID);
}

static void queue_resize_leaves(GtkWidget* widget, gpointer) {
  if (GTK_IS_CONTAINER(widget)) {
    gtk_container_forall(GTK_CONTAINER(widget), queue_resize_leaves, nullptr);
  } else {
    gtk_widget_queue_resize(widget);
  }
}

// On Wayland the view renders into a subsurface of the window's surface, which
// GTK replaces each time the window is hidden and shown. The view only moves
// to the new surface on a size allocation, so a window shown again at the same
// size stays black until resized:
// https://github.com/flutter/flutter/issues/197519
static gboolean window_map_cb(GtkWidget* window, GdkEvent* event,
                              FlView* view) {
  queue_resize_leaves(GTK_WIDGET(view), nullptr);
  return FALSE;
}

static gboolean ensure_webview_plugin_loaded(MyApplication* self) {
  if (self->webview_plugin_loaded) {
    return TRUE;
  }
  if (self->view == nullptr) {
    return FALSE;
  }
  g_autofree gchar* exe_path = g_file_read_link("/proc/self/exe", nullptr);
  if (exe_path == nullptr) {
    return FALSE;
  }
  g_autofree gchar* exe_dir = g_path_get_dirname(exe_path);
  g_autofree gchar* plugin_path = g_build_filename(
      exe_dir, "lib", "libflutter_inappwebview_linux_plugin.so", nullptr);
  // Keep handle alive for the lifetime of the process (plugin owns static GTypes).
  void* handle = dlopen(plugin_path, RTLD_NOW | RTLD_LOCAL);
  if (handle == nullptr) {
    g_warning("Failed to lazy-load WebView plugin %s: %s", plugin_path,
              dlerror());
    return FALSE;
  }
  using RegisterFn = void (*)(FlPluginRegistrar*);
  auto register_fn = reinterpret_cast<RegisterFn>(
      dlsym(handle, "flutter_inappwebview_linux_plugin_register_with_registrar"));
  if (register_fn == nullptr) {
    g_warning("WebView plugin missing register symbol: %s", dlerror());
    return FALSE;
  }
  g_autoptr(FlPluginRegistrar) registrar =
      fl_plugin_registry_get_registrar_for_plugin(
          FL_PLUGIN_REGISTRY(self->view), "FlutterInappwebviewLinuxPlugin");
  register_fn(registrar);
  self->webview_plugin_loaded = TRUE;
  return TRUE;
}

static void linux_runtime_method_call_cb(FlMethodChannel* channel,
                                         FlMethodCall* method_call,
                                         gpointer user_data) {
  MyApplication* self = MY_APPLICATION(user_data);
  const gchar* method = fl_method_call_get_name(method_call);
  g_autoptr(FlMethodResponse) response = nullptr;
  if (g_strcmp0(method, "ensureWebViewPlugin") == 0) {
    g_autoptr(FlValue) result =
        fl_value_new_bool(ensure_webview_plugin_loaded(self));
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(result));
  } else if (g_strcmp0(method, "mallocTrim") == 0) {
    g_autoptr(FlValue) result = fl_value_new_bool(malloc_trim(0) != 0);
    response = FL_METHOD_RESPONSE(fl_method_success_response_new(result));
  } else {
    response = FL_METHOD_RESPONSE(fl_method_not_implemented_response_new());
  }
  fl_method_call_respond(method_call, response, nullptr);
}

static void linux_runtime_register(MyApplication* self, FlView* view) {
  self->view = view;
  FlEngine* engine = fl_view_get_engine(view);
  FlBinaryMessenger* messenger = fl_engine_get_binary_messenger(engine);
  g_autoptr(FlStandardMethodCodec) codec = fl_standard_method_codec_new();
  g_clear_object(&self->runtime_channel);
  self->runtime_channel = fl_method_channel_new(
      messenger, kLinuxRuntimeChannel, FL_METHOD_CODEC(codec));
  fl_method_channel_set_method_call_handler(
      self->runtime_channel, linux_runtime_method_call_cb, self, nullptr);
}

static void my_application_activate(GApplication* application) {
  MyApplication* self = MY_APPLICATION(application);

  GList* windows = gtk_application_get_windows(GTK_APPLICATION(application));
  if (windows != nullptr) {
    gtk_window_present(GTK_WINDOW(windows->data));
    return;
  }

  GtkWindow* window =
      GTK_WINDOW(gtk_application_window_new(GTK_APPLICATION(application)));

  gtk_window_set_title(window, APPLICATION_NAME);
  set_window_icon(window);

  if (!uses_native_title_bar()) {
    GtkWidget* empty_header = gtk_box_new(GTK_ORIENTATION_HORIZONTAL, 0);
    gtk_widget_set_size_request(empty_header, -1, 0);
    gtk_widget_show(empty_header);
    gtk_window_set_titlebar(window, empty_header);
  }

  gtk_window_set_default_size(window, 1280, 720);

  g_autoptr(FlDartProject) project = fl_dart_project_new();
  fl_dart_project_set_dart_entrypoint_arguments(
      project, self->dart_entrypoint_arguments);

  FlView* view = fl_view_new(project);
  g_set_object(&self->engine, fl_view_get_engine(view));
  GdkRGBA background_color;
  gdk_rgba_parse(&background_color, "#000000");
  fl_view_set_background_color(view, &background_color);
  gtk_widget_show(GTK_WIDGET(view));
  gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(view));

  g_signal_connect_swapped(view, "first-frame", G_CALLBACK(first_frame_cb),
                           self);
  g_signal_connect(window, "map-event", G_CALLBACK(window_map_cb), view);
  gtk_widget_realize(GTK_WIDGET(view));

  fl_register_plugins(FL_PLUGIN_REGISTRY(view));
  launcher_badge_register(view);
  linux_runtime_register(self, view);

  gtk_widget_grab_focus(GTK_WIDGET(view));
}

static gboolean relaunch_wait_done_cb(gpointer loop) {
  g_main_loop_quit(static_cast<GMainLoop*>(loop));
  return G_SOURCE_REMOVE;
}

static void relaunch_name_vanished_cb(GDBusConnection* connection,
                                      const gchar* name,
                                      gpointer loop) {
  g_main_loop_quit(static_cast<GMainLoop*>(loop));
}

// The app restarts by starting a new process before the old one quits. If the
// new process registered while the old one still owned the app id, it would
// forward to it and exit, leaving nothing running. Waiting for the name to
// vanish also keeps the new instance off the database until the old one is
// gone. On timeout it registers anyway and hands off to the old instance.
static void wait_for_previous_instance_exit() {
  g_autoptr(GMainLoop) loop = g_main_loop_new(nullptr, FALSE);
  guint watch = g_bus_watch_name(G_BUS_TYPE_SESSION, APPLICATION_ID,
                                 G_BUS_NAME_WATCHER_FLAGS_NONE, nullptr,
                                 relaunch_name_vanished_cb, loop, nullptr);
  g_autoptr(GSource) timeout =
      g_timeout_source_new_seconds(kRelaunchWaitSeconds);
  g_source_set_callback(timeout, relaunch_wait_done_cb, loop, nullptr);
  g_source_attach(timeout, nullptr);
  g_main_loop_run(loop);
  g_source_destroy(timeout);
  g_bus_unwatch_name(watch);
}

static gboolean my_application_local_command_line(GApplication* application,
                                                  gchar*** arguments,
                                                  int* exit_status) {
  MyApplication* self = MY_APPLICATION(application);
  gchar** args = *arguments;
  if (g_strcmp0(args[1], kRelaunchArgument) == 0) {
    g_free(args[1]);
    memmove(&args[1], &args[2], (g_strv_length(&args[2]) + 1) * sizeof(*args));
    wait_for_previous_instance_exit();
  }
  self->dart_entrypoint_arguments = g_strdupv(args + 1);

  g_autoptr(GError) error = nullptr;
  if (!g_application_register(application, nullptr, &error)) {
    g_warning("Failed to register: %s", error->message);
    *exit_status = 1;
    return TRUE;
  }

  g_application_activate(application);
  *exit_status = 0;

  return FALSE;
}

static void my_application_startup(GApplication* application) {

  G_APPLICATION_CLASS(my_application_parent_class)->startup(application);
}

static void my_application_shutdown(GApplication* application) {

  G_APPLICATION_CLASS(my_application_parent_class)->shutdown(application);
}

static void my_application_dispose(GObject* object) {
  MyApplication* self = MY_APPLICATION(object);
  if (self->runtime_channel != nullptr) {
    fl_method_channel_set_method_call_handler(self->runtime_channel, nullptr,
                                              nullptr, nullptr);
    g_clear_object(&self->runtime_channel);
  }
  self->view = nullptr;
  g_clear_pointer(&self->dart_entrypoint_arguments, g_strfreev);
  g_clear_object(&self->engine);
  G_OBJECT_CLASS(my_application_parent_class)->dispose(object);
}

static void my_application_class_init(MyApplicationClass* klass) {
  G_APPLICATION_CLASS(klass)->activate = my_application_activate;
  G_APPLICATION_CLASS(klass)->local_command_line =
      my_application_local_command_line;
  G_APPLICATION_CLASS(klass)->startup = my_application_startup;
  G_APPLICATION_CLASS(klass)->shutdown = my_application_shutdown;
  G_OBJECT_CLASS(klass)->dispose = my_application_dispose;
}

static void my_application_init(MyApplication* self) {}

MyApplication* my_application_new() {
  g_set_prgname(APPLICATION_ID);
  g_set_application_name(APPLICATION_NAME);

  return MY_APPLICATION(g_object_new(
      my_application_get_type(), "application-id", APPLICATION_ID, "flags",
      G_APPLICATION_HANDLES_COMMAND_LINE | G_APPLICATION_HANDLES_OPEN,
      nullptr));
}
