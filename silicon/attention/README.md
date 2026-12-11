# Attention silicon

`fa_rdna2` launch bounds and LDS/VGPR budget, GQA subgroup dispatch, FlashKDA on gfx1030.

Up: [silicon/](../README.md)

| Page | Contents |
|---|---|
| [fa-occupancy.md](fa-occupancy.md) | Live `fa_rdna2` LDS/VGPR/`__launch_bounds__` |
| [fa-gqa.md](fa-gqa.md) | FA GQA subgroup default; HEAD_DIM 128/256 prefill (@ `bb40498c`); true variant dropped. Update @ `32d4cd85` (#256): 2D register tile, fdot2 PV, D=128 LDS 51,200 B / D=256 33,792 B, 2 WG/WGP, CTA swizzle. Update @ `315fcb70` (#257): TU split, layout traits, D=256 spill gone (box 177–185 VGPR, PR 116–127), same ISA counts, same LDS |
| [flashkda.md](flashkda.md) | FlashKDA: no SM90/CUTLASS/bf16; 128×128 state = `fdot2` later |

## Sources

This is an index page; it makes no technical claims of its own. Primary sources are cited with footnotes and a `## Sources` section on each linked page.
