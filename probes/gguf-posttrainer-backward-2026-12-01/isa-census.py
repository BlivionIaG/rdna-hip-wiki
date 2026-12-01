#!/usr/bin/env python3
"""Count DOT / memory instruction classes per kernel in the -save-temps .s.
usage: python3 isa-census.py main-hip-amdgcn-amd-amdhsa-gfx1030.s > isa-census.txt"""
import re, sys, collections
s = open(sys.argv[1]).read()
funcs = re.findall(r'^(\S+):\s*; @(\S+)\n(.*?)^\.Lfunc_end\d+:', s, re.M | re.S)
pat = r'^\s+(v_dot\w+|global_\w+|buffer_\w+|scratch_\w+|s_load\w+|ds_\w+|v_cvt_f16_f32\w*)'
for name, _, body in funcs:
    if not re.search(r'gguf|lora', name):
        continue
    c = collections.Counter(re.findall(pat, body, re.M))
    print(name)
    for k in sorted(c):
        print(f'  {k:28s} {c[k]}')
print('wave32 kernels:', len(re.findall(r'\.amdhsa_wavefront_size32 1', s)),
      '/ WGP-mode kernels:', len(re.findall(r'\.amdhsa_workgroup_processor_mode 1', s)),
      '/ total kernels:', len(re.findall(r'^\s+\.amdhsa_kernel ', s, re.M)))
