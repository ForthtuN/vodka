# Custom Vodka ports
- Rohan #4573: https://github.com/larpcity/larp/pull/4573 — LARP_COMMITTED_RT_PLACED_TEST=1.
- Recording priority #6004: https://github.com/larpcity/larp/pull/6004 — enabled with LARP_OPT_RECORD_PRIORITY=1.
- Heap V3.4.1: https://github.com/ForthtuN/larp/commit/12a24535251b401ab62cfa182b2a156a067d37fd — opt-in, profile scripts/heap-v341.psd1.
- Pipeline/FG diagnostics: `LARP_STALL_DIAGNOSTICS=1`; GPU wait reason breakdown in hitch logs.
- [Vodka v0.7.1](https://github.com/skuza-oss/vodka/releases/tag/v0.7.1): keep upstream `LARP_RECORD_PRIORITY=0` when using #6004.
- Adapt post-hitch diagnostics to v0.7.1's fallible host initialization.
- [Vodka v0.7.4](https://github.com/skuza-oss/vodka/releases/tag/v0.7.4): retain custom Heap, Rohan, #6004, Scratch VRAM and stall diagnostics.
- Preserve translator priority via `LARP_THIN_PRIORITY=1` ([#2352](https://github.com/skuza-oss/vodka/pull/2352)); keep Early and Largest First off.
- Enable v0.7.4 audio worker priority; retain Auto-derived 8 subrender workers on this 16-thread CPU.
