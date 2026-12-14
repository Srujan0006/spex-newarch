# Sign-off constraints (pd/a1, 2026-12-14): the flow's default SDC, then the same clock uncertainty as pnr.sdc.
# Setup keeps the default (CLOCK_UNCERTAINTY_CONSTRAINT, 0.25 ns); hold uses 0.10 ns: launch and capture are the same
# edge, so cycle-to-cycle jitter does not apply, and propagated clocks already put the real skew in every hold check.
# The 5 % timing derate stays. pnr.sdc's 0.010 pF pin limit is not repeated here: at sign-off it would be a false violation.
source $::env(FALLBACK_SDC)
set_clock_uncertainty -setup $::env(CLOCK_UNCERTAINTY_CONSTRAINT) [all_clocks]
set_clock_uncertainty -hold 0.10 [all_clocks]
