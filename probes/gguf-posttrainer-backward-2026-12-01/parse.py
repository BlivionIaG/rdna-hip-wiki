#!/usr/bin/env python3
"""Summarise -Rpass-analysis=kernel-resource-usage remarks into one table.
usage: python3 parse.py resusage-*.txt > summary.txt"""
import re, subprocess, sys
KEYS = ['VGPRs', 'SGPRs', 'ScratchSize [bytes/lane]', 'VGPRs Spill', 'LDS Size [bytes/block]', 'Occupancy [waves/SIMD]']
for f in sys.argv[1:]:
    rows, cur = [], None
    for l in open(f):
        m = re.search(r'Function Name: (\S+)', l)
        if m:
            cur = {'name': m.group(1)}; rows.append(cur); continue
        m = re.search(r'remark: \S+:\s+(.+?): (\S+) \[', l)
        if m and cur is not None:
            cur[m.group(1)] = m.group(2)
    print(f'== {f}')
    print('kernel | VGPR | SGPR | scratch B/lane | VGPR spill | LDS B | waves/SIMD')
    for r in rows:
        n = subprocess.run(['c++filt', '-p'], input=r['name'], capture_output=True, text=True).stdout.strip()
        if not re.search(r'gguf|lora|dense_gemm|quantize', n):
            continue
        print(n, '|', ' | '.join(r.get(k, '?') for k in KEYS))
