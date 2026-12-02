TOOLCHAIN_DIR=/opt/oss-cad-suite/bin/
BUILD  ?= build
DEVICE  = GW2AR-LV18QN88C8/I7
FAMILY  = GW2A-18C
FREQ    = 27

BLOCKS = adder_16bit.v half_adder.v full_adder.v

test: test-half_adder test-adder_4bit

# Simulation: iverilog compiles a test bench, vvp runs it.
# The waveform (.vcd) lands in $(BUILD), next to the compiled test bench.
$(BUILD)/%_tb.vvp: %_tb.v $(BLOCKS)
	mkdir -p $(BUILD)
	$(TOOLCHAIN_DIR)/iverilog -s $*_tb -o $@ $^

test-%: $(BUILD)/%_tb.vvp
	cd $(BUILD) && $(TOOLCHAIN_DIR)/vvp $*_tb.vvp

# The board: the same four tools as in chapter 1.
$(BUILD)/%.json: %.v $(BLOCKS)
	mkdir -p $(BUILD)
	$(TOOLCHAIN_DIR)/yosys -q -p "read_verilog $^; synth_gowin -top top -json $@"

$(BUILD)/%_pnr.json: $(BUILD)/%.json %.cst
	$(TOOLCHAIN_DIR)/nextpnr-himbaechel --json $< --write $@ --device $(DEVICE) \
		--vopt family=$(FAMILY) --vopt cst=$*.cst --freq $(FREQ)

build-%: %.v $(BLOCKS)
	$(TOOLCHAIN_DIR)/yosys -p "read_verilog $^; synth_gowin -top $*"

clean:
	rm -rf $(BUILD)

.PHONY: test clean
.PRECIOUS: $(BUILD)/%_tb.vvp $(BUILD)/%.json $(BUILD)/%_pnr.json
