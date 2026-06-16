GHDL ?= ghdl
GTKWAVE ?= gtkwave

GHDL_STD ?= --std=08
TOP      ?= tb_sdr_downsampler
WAVE     ?= sim/$(TOP).ghw
SYNTH_TOP ?= sdr_downsampler_top
SYNTH_NETLIST ?= generated/ghdl/$(SYNTH_TOP)_synth.vhd

RTL_SRCS := \
	rtl/sdr_types_pkg.vhd \
	rtl/nco.vhd \
	rtl/mixer.vhd \
	rtl/low_pass_fir.vhd \
	rtl/decimator.vhd \
	rtl/sdr_downsampler_top.vhd

SIM_SRCS := \
	sim/tb_sdr_downsampler.vhd

SRCS := $(RTL_SRCS) $(SIM_SRCS)

.PHONY: all compile analyze elaborate sim run artifacts synth-netlist wave clean

all: sim

compile: analyze elaborate

analyze:
	$(GHDL) -a $(GHDL_STD) $(SRCS)

elaborate: analyze
	$(GHDL) -e $(GHDL_STD) $(TOP)

sim run: elaborate
	$(GHDL) -r $(GHDL_STD) $(TOP) --wave=$(WAVE)

artifacts: synth-netlist

synth-netlist:
	mkdir -p generated/ghdl
	$(GHDL) synth $(GHDL_STD) $(RTL_SRCS) -e $(SYNTH_TOP) > $(SYNTH_NETLIST)

wave: $(WAVE)
	$(GTKWAVE) $(WAVE)

clean:
	rm -f *.o e~*.o $(TOP) work-obj*.cf $(WAVE)
