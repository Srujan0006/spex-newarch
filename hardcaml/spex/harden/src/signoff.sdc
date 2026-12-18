# Sign-off constraints: the flow's default SDC, with its 0.25 ns clock uncertainty for setup and hold (pd/f1-hold25,
# 2026-12-17; pd/a1 had used 0.10 ns for hold) and the 5 % timing derate.
# pnr.sdc's 0.010 pF pin limit is not repeated here: at sign-off it would be a false violation.
source $::env(FALLBACK_SDC)
