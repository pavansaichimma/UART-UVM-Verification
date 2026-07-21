`timescale 1ns/1ps

import uvm_pkg::*;
import uart_pkg::*;

`include "uvm_macros.svh"

`include "uart_if.sv"
`include "uart_assertions.sv"

module testbench;

  // Clock
  logic clk;

  initial clk = 0;
  always #20 clk = ~clk;

  // Interface
  uart_if vif(clk);

  // Loopback connection
  assign vif.rx_in = vif.tx_out;

  // DUT
  uart_main DUT (
      .clk      (clk),
      .rst      (vif.rst),
      .rx_in    (vif.rx_in),
      .data_in  (vif.data_in),
      .tx_out   (vif.tx_out),
      .data_out (vif.data_out),
      .tx_done  (vif.tx_done),
      .rx_done  (vif.rx_done),
      .tx_start (vif.tx_start)
  );

  // Assertions
  uart_assertions asrt (
      .clk      (clk),
      .rst      (vif.rst),
      .tx_start (vif.tx_start),
      .tx_done  (vif.tx_done),
      .rx_done  (vif.rx_done),
      .tx_out   (vif.tx_out),
      .data_out (vif.data_out)
  );

  initial begin
      vif.rst      = 1'b1;
      vif.tx_start = 1'b0;

      repeat (5) @(posedge clk);
      vif.rst = 1'b0;
  end

  initial begin
      uvm_config_db#(virtual uart_if)::set(null, "*", "vif", vif);
      run_test("uart_test");
  end

  initial begin
      $dumpfile("dump.vcd");
      $dumpvars(0, testbench);
  end

endmodule
