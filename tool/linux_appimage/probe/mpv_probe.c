// Usage: mpv_probe FILE...
// Plays each file to the end through the bundled libmpv with null audio and video outputs and
// fails unless every audio and video track decoded at least one frame.
#include <mpv/client.h>
#include <stdio.h>
#include <string.h>

static int check(mpv_handle *mpv, const char *path)
{
    mpv_command(mpv, (const char *[]){"loadfile", path, NULL});
    int decoded = 1;
    for (;;) {
        mpv_event *event = mpv_wait_event(mpv, 30);
        if (event->event_id == MPV_EVENT_NONE) {
            printf("FAIL %s: no end of file after 30 s\n", path);
            return 1;
        }
        if (event->event_id == MPV_EVENT_PLAYBACK_RESTART) {
            int64_t tracks = 0;
            mpv_get_property(mpv, "track-list/count", MPV_FORMAT_INT64, &tracks);
            for (int64_t i = 0; i < tracks; i++) {
                char name[64];
                snprintf(name, sizeof name, "track-list/%lld/type", (long long)i);
                char *type = mpv_get_property_string(mpv, name);
                snprintf(name, sizeof name, "track-list/%lld/codec", (long long)i);
                char *codec = mpv_get_property_string(mpv, name);
                const char *params = type && !strcmp(type, "video")   ? "video-params/pixelformat"
                                     : type && !strcmp(type, "audio") ? "audio-params/format"
                                                                      : NULL;
                char *value = params ? mpv_get_property_string(mpv, params) : NULL;
                if (params && !value) {
                    printf("FAIL %s: %s track (%s) did not decode\n", path, type, codec ? codec : "?");
                    decoded = 0;
                } else if (params) {
                    printf("ok %s: %s %s -> %s\n", path, type, codec ? codec : "?", value);
                }
                mpv_free(value);
                mpv_free(codec);
                mpv_free(type);
            }
        }
        if (event->event_id == MPV_EVENT_END_FILE) {
            mpv_event_end_file *end = event->data;
            if (end->reason != MPV_END_FILE_REASON_EOF) {
                printf("FAIL %s: playback ended with %s\n", path, mpv_error_string(end->error));
                return 1;
            }
            return decoded ? 0 : 1;
        }
    }
}

int main(int argc, char **argv)
{
    mpv_handle *mpv = mpv_create();
    if (!mpv)
        return 1;
    mpv_set_option_string(mpv, "vo", "null");
    mpv_set_option_string(mpv, "ao", "null");
    mpv_set_option_string(mpv, "untimed", "yes");
    mpv_set_option_string(mpv, "msg-level", "all=warn");
    mpv_set_option_string(mpv, "terminal", "yes");
    if (mpv_initialize(mpv) < 0)
        return 1;
    printf("libmpv %s\n", mpv_get_property_string(mpv, "mpv-version"));
    int failures = 0;
    for (int i = 1; i < argc; i++)
        failures += check(mpv, argv[i]);
    mpv_terminate_destroy(mpv);
    return failures || argc < 2;
}
