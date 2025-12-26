# RTL Labs Makefile
# Usage:
#   make lab1.sim     - Compile and simulate lab1
#   make lab1.wav     - Open GTKWave with lab1 waveforms
#   make lab1.clean   - Clean lab1 simulation files
#   make clean        - Clean all simulation files

SHELL := /bin/bash

# Verilator flags
VFLAGS = --binary --trace --timing -Wall -Wno-fatal

# Lab numbers (easily expandable - just add more numbers here)
LABS = 1 2 3 4 5 6 7

.PHONY: help
help:
	@echo "RTL Labs Makefile"
	@echo "=================="
	@echo "Available commands:"
	@echo "  make labN.sim   - Compile and simulate labN"
	@echo "  make labN.wav   - Open GTKWave with labN waveforms"
	@echo "  make labN.grade - Run autograder for labN"
	@echo "  make labN.clean - Clean labN simulation files"
	@echo "  make clean      - Clean all simulation files"
	@echo "  make list       - List all labs and their files"
	@echo ""
	@echo "Available labs: $(LABS)"

# Macro to define rules for each lab
define LAB_RULES
lab$(1).sim:
	@echo "=== Compiling and Simulating Lab $(1) ==="
	@if ! ls lab$(1)/src/*.sv 1>/dev/null 2>&1; then \
		echo "Error: No SystemVerilog files found in lab$(1)/src"; \
		exit 1; \
	fi
	@if ! ls lab$(1)/tb/*.sv 1>/dev/null 2>&1; then \
		echo "Error: No testbench files found in lab$(1)/tb"; \
		exit 1; \
	fi
	@mkdir -p lab$(1)/sim/obj_dir
	@TB_MODULE=$$$$(grep -h "^module tb_" lab$(1)/tb/*.sv | head -1 | cut -d' ' -f2 | cut -d';' -f1); \
	if [ -z "$$$$TB_MODULE" ]; then \
		echo "Error: No testbench module found (must start with 'tb_')"; \
		exit 1; \
	fi; \
	echo "Top module: $$$$TB_MODULE"; \
	verilator $(VFLAGS) \
		--top $$$$TB_MODULE \
		-Mdir lab$(1)/sim/obj_dir \
		lab$(1)/src/*.sv \
		lab$(1)/tb/*.sv
	@echo "--- Running Simulation ---"
	@TB_MODULE=$$$$(grep -h "^module tb_" lab$(1)/tb/*.sv | head -1 | cut -d' ' -f2 | cut -d';' -f1); \
	cd lab$(1)/sim && ./obj_dir/V$$$$TB_MODULE
	@echo "=== Simulation Complete ==="
	@if ls lab$(1)/sim/*.vcd 1>/dev/null 2>&1; then \
		echo "Waveform saved to lab$(1)/sim/*.vcd"; \
		echo "Run 'make lab$(1).wav' to view waveforms"; \
	fi

lab$(1).wav:
	@echo "=== Opening GTKWave for Lab $(1) ==="
	@VCD_FILE=$$$$(ls lab$(1)/sim/*.vcd 2>/dev/null | head -n 1); \
	if [ -z "$$$$VCD_FILE" ]; then \
		echo "Error: No VCD file found in lab$(1)/sim/"; \
		echo "Run 'make lab$(1).sim' first"; \
		exit 1; \
	fi; \
	if [ -f "lab$(1)/waveform.gtkw" ]; then \
		echo "Loading GTKWave save file: lab$(1)/waveform.gtkw"; \
		gtkwave "$$$$VCD_FILE" lab$(1)/waveform.gtkw & \
	else \
		gtkwave "$$$$VCD_FILE" & \
	fi

lab$(1).grade:
	@bash scripts/autograder.sh lab$(1)

lab$(1).clean:
	@echo "=== Cleaning Lab $(1) ==="
	rm -rf lab$(1)/sim/*
	@echo "Lab $(1) cleaned"
endef

# Generate rules for all labs
$(foreach lab,$(LABS),$(eval $(call LAB_RULES,$(lab))))

.PHONY: clean list
clean:
	@echo "=== Cleaning All Labs ==="
	@for lab in $(LABS); do \
		rm -rf lab$$lab/sim/*; \
	done
	@echo "All labs cleaned"

list:
	@echo "Available labs:"
	@for lab in $(LABS); do \
		echo "  lab$$lab"; \
		if [ -d "lab$$lab/src" ]; then \
			echo "    Source files: $$(ls lab$$lab/src/*.sv 2>/dev/null | wc -l)"; \
		fi; \
		if [ -d "lab$$lab/tb" ]; then \
			echo "    Testbench files: $$(ls lab$$lab/tb/*.sv 2>/dev/null | wc -l)"; \
		fi; \
	done
