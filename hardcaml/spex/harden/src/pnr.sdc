# Place-and-route constraints: the flow's default constraints plus one targeted design-rule limit.
# Sign-off timing still uses the default constraints (SIGNOFF_SDC_FILE is unset), so the final checks are against
# the libraries' own limits.
source $::env(FALLBACK_SDC)

# WO-3.1 harden 7: in harden 6, u_rec1/A_DOUT[6] drove a single repair buffer about 70 um away, but the detailed
# route detoured about 350 um and the pin ended 30.6 % over the macro's 0.064 pF limit. A tighter limit on this pin
# only makes the post-route repair put the buffer next to the pin.
set_max_capacitance 0.010 [get_pins {u_rec1/A_DOUT[6]}]
