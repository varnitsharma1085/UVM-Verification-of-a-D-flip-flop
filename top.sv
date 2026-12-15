`timescale 1ns/1ps

module tb_top;
  import uvm_pkg::*;
  import dff_pkg::*;

  logic clk = 1'b0;
  always #5ns clk = ~clk;

  dff_inf dut_if(.clk(clk));

  dff_rtl dut (
    .clk (dut_if.clk),
    .d   (dut_if.d),
    .q   (dut_if.q)
  );

  initial begin
    uvm_config_db#(virtual dff_inf)::set(null, "*", "vif", dut_if);
    run_test("dff_test");
  end
endmodule
