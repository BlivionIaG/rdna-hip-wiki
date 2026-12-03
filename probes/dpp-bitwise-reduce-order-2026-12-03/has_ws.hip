#if __has_builtin(__builtin_amdgcn_wave_shuffle)
#error HAS_WAVE_SHUFFLE
#else
#error NO_WAVE_SHUFFLE
#endif
