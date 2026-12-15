**D Flip-Flop UVM Testbench**

A simple UVM verification environment in SystemVerilog to test a positive-edge triggered D Flip-Flop (dff_rtl).

**Files**

dut.sv - D Flip-Flop RTL module (clk, d, q)

interface.sv - SystemVerilog interface with clocking blocks for the driver and monitor

sequence_item.sv - Transaction class (dff_txn) holding input d and observed output q_obs

sequence.sv - Generates randomized stimulus transactions

sequencer.sv - Routes transactions from the sequence to the driver

driver.sv - Drives d onto the virtual interface on the negative clock edge

monitor.sv - Samples d and q on the positive clock edge and sends transactions to the scoreboard

agent.sv - Wraps the sequencer, driver, and monitor

scoreboard.sv - Compares sampled q against expected d and tracks pass/fail counts

environment.sv - Connects the agent's analysis port to the scoreboard

test.sv - Builds the environment and starts the sequence

dff_pkg.sv - Package compiling all UVM testbench files

top.sv - Top-level module instantiating the DUT, interface, clock generator (10ns period), and run_test()



**Running the Simulation**

VCS:

vcs -full64 -sverilog -ntb_opts uvm-1.2 dff_pkg.sv interface.sv dut.sv top.sv -R +UVM_TESTNAME=dff_test


Xcelium:

xrun -64bit -uvm dff_pkg.sv interface.sv dut.sv top.sv +UVM_TESTNAME=dff_test


Questa / ModelSim:

vlog -sv dff_pkg.sv interface.sv dut.sv top.sv
vsim -c tb_top +UVM_TESTNAME=dff_test -do "run -all; quit"



