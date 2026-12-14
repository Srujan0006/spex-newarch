# Place-and-route constraints: the flow's default constraints plus one targeted design-rule limit.
# Sign-off timing uses signoff.sdc: the default constraints with the same clock uncertainty as below (pd/a1), and
# without the limit at the end of this file, so the final checks are against the libraries' own limits.
source $::env(FALLBACK_SDC)

# pd/a1 (2026-12-14): setup keeps the default uncertainty; hold uses 0.10 ns (same edge: no jitter; skew is propagated)
set_clock_uncertainty -setup $::env(CLOCK_UNCERTAINTY_CONSTRAINT) [all_clocks]
set_clock_uncertainty -hold 0.10 [all_clocks]

# WO-3.1 harden 7: in harden 6, u_rec1/A_DOUT[6] drove a single repair buffer about 70 um away, but the detailed
# route detoured about 350 um and the pin ended 30.6 % over the macro's 0.064 pF limit. This limit was meant to make
# the post-route repair buffer it at the pin. Measured in harden 7: no effect (the post-route repair saw no violation
# and the result was identical to harden 6), so the overshoot is waived in the datasheet. Kept so the flow is
# unchanged; it does nothing.
set_max_capacitance 0.010 [get_pins {u_rec1/A_DOUT[6]}]
