# Fetch-ahead (F1) layout attempts, 2026-12-11

Owner's request: freeze harden 20, then try the four limits (fetch-ahead first); if that
does not work, do the fallback list. RTL on branch `fetch-ahead` (local, 8cac629): the
shadow record and prediction of ENGINE.md "Fetch-ahead"; flops 2798 -> 3324 [Measured:
synth/sta f1b probe]. All runs: the CI container's LibreLane flow through
OpenROAD.STAPostPNR on this machine (scratchpad `h21*.sh`), harden 20's config otherwise.

| Run | Change from harden 20 config | Result |
|---|---|---|
| h21 (17:43) | none | **failed** at ResizerTimingPostCTS: DPL-0036, 40 instances not legalised after 5277 hold buffers (harden 20: 4706) [Measured: h21.log] |
| h21f2 (18:00) | logic fence (FP_OBSTRUCTIONS) moved right by 2 stripes (x 1271.16 -> 1361.08) | placement passed; **failed** at RepairDesignPostGRT: GRT-0116 congestion, overflow 25 (Metal3 52.7 %) |
| h21f4 (18:20) | fence moved 4 stripes (x 1451.0) | **failed** at ResizerTimingPostGRT: GRT-0116, overflow 35 (Metal3 55.3 %); 204 hold violations at typ before repair |
| h21g (18:55) | h21f4 + GRT_ALLOW_CONGESTION | global routing ended with congestion (Metal3 54.1 %, 5 overflowed tracks); detailed routing: 35,093 violations after pass 0, 31,508 at half of pass 1; **stopped at 20:36** under the 2-hour tool-fight rule (2 h 53 min since the first run) [Measured: h21g.log] |

Harden 20 for comparison: global routing usage 31.7 %, Metal3 44.1 %, overflow 0.

Reading: the shadow adds 512 flops next to the record registers and the SRAM data pins,
whose short paths need hold buffers; the area right of the fence is free, but moving the
fence spreads the logic and the router then runs out of Metal3 near the SRAM pins. A
config that fits would need more than one change (fence, density, possibly a smaller
shadow); the freeze leaves no time to sign one off with a CI harden.

**Verdict (2026-12-11).** Fetch-ahead does not fit harden 20's floorplan with one config
change, and the time left before the freeze (2026-12-13) does not allow a series of CI
hardens. Harden 20 (tag `h20-freeze`) stays the submission; the fetch-ahead RTL, tests,
mutants and proof stay on the local branch `fetch-ahead` for a later shuttle. A next try
would start from: a shadow of 2 beats (256 bits) instead of 4, so the prediction covers
the edge words only, and a placement density below harden 20's.
