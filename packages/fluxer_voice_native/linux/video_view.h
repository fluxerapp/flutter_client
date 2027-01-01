#ifndef FLUXER_VOICE_NATIVE_VIDEO_VIEW_H_
#define FLUXER_VOICE_NATIVE_VIDEO_VIEW_H_

#include <flutter_linux/flutter_linux.h>

#include <cstdint>

#include "video_api.h"

G_DECLARE_FINAL_TYPE(FluxerVoiceVideoView, fluxer_voice_video_view,
                     FLUXER_VOICE, VIDEO_VIEW, FlPixelBufferTexture)

FluxerVoiceVideoView* fluxer_voice_video_view_open(
    FlTextureRegistrar* textures, const fluxer_voice_native::VideoApi* api,
    uint32_t connection, const gchar* session_id);

void fluxer_voice_video_view_close(FluxerVoiceVideoView* view);

#endif
