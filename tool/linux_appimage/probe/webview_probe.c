// Usage: webview_probe CLIP.webm
// Loads a page in the bundled WPE WebKit (headless WPEPlatform, as the web view plugin does),
// runs JavaScript and plays an Opus/WebM clip through Media Source Extensions, which needs the
// web process, GStreamer and the bundled opusparse plugin. Exits 0 once the clip has played.
#include <wpe/headless/wpe-headless.h>
#include <wpe/webkit.h>

static const char *play_clip =
    "const bytes = Uint8Array.from(atob(clip), (c) => c.charCodeAt(0));"
    "const type = 'audio/webm; codecs=\"opus\"';"
    "if (!MediaSource.isTypeSupported(type)) throw new Error(type + ' is not supported');"
    "const source = new MediaSource();"
    "const audio = document.createElement('audio');"
    "audio.src = URL.createObjectURL(source);"
    "document.body.appendChild(audio);"
    "await new Promise((resolve) => source.addEventListener('sourceopen', resolve, { once: true }));"
    "const buffer = source.addSourceBuffer(type);"
    "await new Promise((resolve, reject) => {"
    "  buffer.addEventListener('updateend', resolve, { once: true });"
    "  buffer.addEventListener('error', () => reject(new Error('appendBuffer failed')), { once: true });"
    "  buffer.appendBuffer(bytes);"
    "});"
    "source.endOfStream();"
    "await audio.play();"
    "const start = performance.now();"
    "while (audio.currentTime < 0.5) {"
    "  if (audio.error) throw new Error('media error ' + audio.error.code + ': ' + audio.error.message);"
    "  if (performance.now() - start > 15000)"
    "    throw new Error('stalled at ' + audio.currentTime + ' s, readyState ' + audio.readyState);"
    "  await new Promise((resolve) => setTimeout(resolve, 100));"
    "}"
    "return (6 * 7) + ' played ' + audio.currentTime.toFixed(2) + ' s';";

static GMainLoop *loop;
static int status = 1;
static char *clip_base64;

static void finish(int code)
{
    status = code;
    g_main_loop_quit(loop);
}

static void on_played(GObject *view, GAsyncResult *result, gpointer data)
{
    GError *error = NULL;
    JSCValue *value = webkit_web_view_call_async_javascript_function_finish(WEBKIT_WEB_VIEW(view), result, &error);
    if (!value) {
        g_printerr("FAIL: %s\n", error->message);
        finish(1);
        return;
    }
    char *text = jsc_value_to_string(value);
    g_print("result: %s\n", text);
    finish(g_str_has_prefix(text, "42 played ") ? 0 : 1);
}

static void on_load_changed(WebKitWebView *view, WebKitLoadEvent event, gpointer data)
{
    if (event != WEBKIT_LOAD_FINISHED)
        return;
    GVariantDict arguments;
    g_variant_dict_init(&arguments, NULL);
    g_variant_dict_insert(&arguments, "clip", "s", clip_base64);
    webkit_web_view_call_async_javascript_function(view, play_clip, -1, g_variant_dict_end(&arguments), NULL, NULL,
                                                   NULL, on_played, NULL);
}

static gboolean on_load_failed(WebKitWebView *view, WebKitLoadEvent event, char *uri, GError *error, gpointer data)
{
    g_printerr("FAIL: load of %s failed: %s\n", uri, error->message);
    finish(1);
    return TRUE;
}

static void on_web_process_terminated(WebKitWebView *view, WebKitWebProcessTerminationReason reason, gpointer data)
{
    g_printerr("FAIL: web process terminated (reason %d)\n", reason);
    finish(1);
}

static gboolean on_timeout(gpointer data)
{
    g_printerr("FAIL: no result after 60 s\n");
    finish(1);
    return G_SOURCE_REMOVE;
}

int main(int argc, char **argv)
{
    GError *error = NULL;
    char *clip;
    gsize length;
    if (argc != 2 || !g_file_get_contents(argv[1], &clip, &length, &error)) {
        g_printerr("usage: webview_probe CLIP.webm%s%s\n", error ? ": " : "", error ? error->message : "");
        return 2;
    }
    clip_base64 = g_base64_encode((const guchar *)clip, length);
    loop = g_main_loop_new(NULL, FALSE);
    WPEDisplay *display = wpe_display_headless_new();
    if (!wpe_display_connect(display, &error)) {
        g_printerr("FAIL: headless display: %s\n", error->message);
        return 1;
    }
    WebKitSettings *settings = webkit_settings_new();
    webkit_settings_set_media_playback_requires_user_gesture(settings, FALSE);
    WebKitWebView *view = g_object_new(WEBKIT_TYPE_WEB_VIEW, "display", display, "settings", settings, NULL);
    g_print("WPE WebKit %u.%u.%u\n", webkit_get_major_version(), webkit_get_minor_version(),
            webkit_get_micro_version());
    g_signal_connect(view, "load-changed", G_CALLBACK(on_load_changed), NULL);
    g_signal_connect(view, "load-failed", G_CALLBACK(on_load_failed), NULL);
    g_signal_connect(view, "web-process-terminated", G_CALLBACK(on_web_process_terminated), NULL);
    g_timeout_add_seconds(60, on_timeout, NULL);
    // Media Source blob URLs need a non-opaque origin; nothing is fetched from it.
    webkit_web_view_load_html(view, "<!doctype html><title>probe</title><body></body>", "http://localhost/");
    g_main_loop_run(loop);
    return status;
}
