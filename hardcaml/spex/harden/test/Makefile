# Makefile
# See https://docs.cocotb.org/en/stable/quickstart.html for more info

# defaults
SIM ?= icarus
FST ?= -fst # Use more efficient FST format
TOPLEVEL_LANG ?= verilog
SRC_DIR = $(PWD)/../src
PROJECT_SOURCES = project.v spex_chip.v
# IHP SRAM behavioural models (IHP-Open-PDK 2bbec755, Apache-2.0), copied into test/ by
# hardcaml/spex/harden/sync_root.py; the RTL and the gate-level netlist both instantiate the macros
SRAM_MODELS = $(addprefix $(PWD)/,RM_IHPSG13_1P_256x64_c2_bm_bist.v RM_IHPSG13_1P_256x32_c2_bm_bist.v RM_IHPSG13_1P_core_behavioral_bm_bist.v)

ifneq ($(GATES),yes)

# RTL simulation:
SIM_BUILD				= sim_build/rtl
# the SRAM models' timing view reads *_DELAY nets that Icarus never drives (every read X); use the functional view
COMPILE_ARGS    += -DFUNCTIONAL
VERILOG_SOURCES += $(addprefix $(SRC_DIR)/,$(PROJECT_SOURCES))
VERILOG_SOURCES += $(PWD)/gate_cells.v
VERILOG_SOURCES += $(SRAM_MODELS)

else

# Gate level simulation:
SIM_BUILD				= sim_build/gl
COMPILE_ARGS    += -DGL_TEST
COMPILE_ARGS    += -DFUNCTIONAL
COMPILE_ARGS    += -DSIM
VERILOG_SOURCES += $(PDK_ROOT)/ihp-sg13cmos5l/libs.ref/sg13cmos5l_io/verilog/sg13cmos5l_io.v
VERILOG_SOURCES += $(PDK_ROOT)/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/verilog/sg13cmos5l_udp.v
# the PDK cell models feed their flops from delayed_* nets that only timing checks drive; Icarus leaves them
# undriven (every flop Z), so use the functional copy hardcaml/spex/synth/gl_cells.py writes (rule at the end)
VERILOG_SOURCES += $(PWD)/cells_functional.v

# this gets copied in by the GDS action workflow
VERILOG_SOURCES += $(PWD)/gate_level_netlist.v
VERILOG_SOURCES += $(SRAM_MODELS)

endif

# Allow sharing configuration between design and testbench via `include`:
COMPILE_ARGS 		+= -I$(SRC_DIR)

# Include the testbench sources:
VERILOG_SOURCES += $(PWD)/tb.v
TOPLEVEL = tb

# List test modules to run, separated by commas and without the .py suffix:
COCOTB_TEST_MODULES = test

# include cocotb's make rules to take care of the simulator setup
include $(shell cocotb-config --makefiles)/Makefile.sim

# after the include, so it is not the default goal
$(PWD)/cells_functional.v: $(PDK_ROOT)/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/verilog/sg13cmos5l_stdcell.v
	python3 $(PWD)/../hardcaml/spex/synth/gl_cells.py $< $@
