#include "my_application.h"

// Packaged builds carry GStreamer plugins that hosts often lack (opusparse,
// needed for YouTube's Opus audio in the web view) in lib/gstreamer-1.0. The
// path has to be set before anything initializes GStreamer, and WebKit's web
// process inherits it.
static void add_bundled_gstreamer_plugins() {
  g_autofree gchar* exe = g_file_read_link("/proc/self/exe", nullptr);
  if (exe == nullptr) {
    return;
  }
  g_autofree gchar* dir = g_path_get_dirname(exe);
  g_autofree gchar* plugins =
      g_build_filename(dir, "lib", "gstreamer-1.0", nullptr);
  if (!g_file_test(plugins, G_FILE_TEST_IS_DIR)) {
    return;
  }
  const gchar* current = g_getenv("GST_PLUGIN_PATH");
  g_autofree gchar* value =
      current != nullptr && current[0] != '\0'
          ? g_strjoin(G_SEARCHPATH_SEPARATOR_S, plugins, current, nullptr)
          : g_strdup(plugins);
  g_setenv("GST_PLUGIN_PATH", value, TRUE);
}

int main(int argc, char** argv) {
  add_bundled_gstreamer_plugins();
  g_autoptr(MyApplication) app = my_application_new();
  return g_application_run(G_APPLICATION(app), argc, argv);
}
