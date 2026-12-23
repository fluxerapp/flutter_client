#ifndef FLUXER_VOICE_FNF_DEEPFILTER_H_
#define FLUXER_VOICE_FNF_DEEPFILTER_H_

#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct FnfDeepFilter FnfDeepFilter;

#define FNF_DF_LEVEL_LIGHT 0
#define FNF_DF_LEVEL_BALANCED 1
#define FNF_DF_LEVEL_MAX 2

FnfDeepFilter* fnf_df_create(void);
FnfDeepFilter* fnf_df_create_with_level(int level);
size_t fnf_df_frame_size(void);
void fnf_df_reset(FnfDeepFilter* state);
float fnf_df_process_frame(FnfDeepFilter* state, const float* input,
                           float* output);
void fnf_df_destroy(FnfDeepFilter* state);

#ifdef __cplusplus
}
#endif

#endif
