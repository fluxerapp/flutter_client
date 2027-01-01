#include "portal_sources.h"

#include <gio/gio.h>

#include <atomic>
#include <cstdint>

namespace {

constexpr char kPortalName[] = "org.freedesktop.portal.Desktop";
constexpr char kPortalPath[] = "/org/freedesktop/portal/desktop";
constexpr char kScreenCast[] = "org.freedesktop.portal.ScreenCast";
constexpr char kTypes[] = "types";
constexpr uint32_t kWindow = 2;

std::atomic<uint32_t> g_offered{0};

bool is_wayland_session() {
  const gchar* session = g_getenv("XDG_SESSION_TYPE");
  return session != nullptr && g_str_has_prefix(session, "wayland") &&
         g_getenv("WAYLAND_DISPLAY") != nullptr;
}

GVariant* with_windows(GVariant* body) {
  const gchar* session = nullptr;
  g_autoptr(GVariant) options = nullptr;
  g_variant_get(body, "(&o@a{sv})", &session, &options);
  g_auto(GVariantDict) changed;
  g_variant_dict_init(&changed, options);
  guint32 types = 0;
  g_variant_dict_lookup(&changed, kTypes, "u", &types);
  g_variant_dict_insert(&changed, kTypes, "u", types | g_offered.load());
  return g_variant_new("(o@a{sv})", session, g_variant_dict_end(&changed));
}

GDBusMessage* on_message(GDBusConnection* connection, GDBusMessage* message,
                         gboolean incoming, gpointer user_data) {
  if (incoming || g_offered.load() == 0 ||
      g_strcmp0(g_dbus_message_get_member(message), "SelectSources") != 0 ||
      g_strcmp0(g_dbus_message_get_interface(message), kScreenCast) != 0) {
    return message;
  }
  GVariant* body = g_dbus_message_get_body(message);
  if (body == nullptr ||
      !g_variant_is_of_type(body, G_VARIANT_TYPE("(oa{sv})"))) {
    return message;
  }
  GDBusMessage* changed = g_dbus_message_copy(message, nullptr);
  if (changed == nullptr) {
    return message;
  }
  g_dbus_message_set_body(changed, with_windows(body));
  g_object_unref(message);
  return changed;
}

void on_available_types(GObject* source, GAsyncResult* result,
                        gpointer user_data) {
  g_autoptr(GVariant) reply = g_dbus_connection_call_finish(
      G_DBUS_CONNECTION(source), result, nullptr);
  if (reply == nullptr) {
    return;
  }
  g_autoptr(GVariant) types = nullptr;
  g_variant_get(reply, "(v)", &types);
  if (g_variant_is_of_type(types, G_VARIANT_TYPE_UINT32)) {
    g_offered = g_variant_get_uint32(types) & kWindow;
  }
}

}

void offer_windows_in_screen_share_portal() {
  if (!is_wayland_session()) {
    return;
  }
  g_autoptr(GDBusConnection) bus =
      g_bus_get_sync(G_BUS_TYPE_SESSION, nullptr, nullptr);
  if (bus == nullptr) {
    return;
  }
  g_dbus_connection_add_filter(bus, on_message, nullptr, nullptr);
  g_dbus_connection_call(
      bus, kPortalName, kPortalPath, "org.freedesktop.DBus.Properties", "Get",
      g_variant_new("(ss)", kScreenCast, "AvailableSourceTypes"),
      G_VARIANT_TYPE("(v)"), G_DBUS_CALL_FLAGS_NONE, -1, nullptr,
      on_available_types, nullptr);
}
