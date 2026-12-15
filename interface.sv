interface dff_inf(input logic clk);
  logic d;
  logic q;

  // Driver changes D on the falling edge, away from the DUT's sampling edge.
  clocking drv_cb @(negedge clk);
    output d;
  endclocking
endinterface
