package uart_pkg;

  // Import UVM package
  import uvm_pkg::*;
  `include "uvm_macros.svh"

  // Transaction
  `include "uart_transaction.sv"

  // Sequencer and Sequence
  `include "uart_sequencer.sv"
  `include "uart_sequence.sv"

  // Agent Components
  `include "uart_driver.sv"
  `include "uart_monitor.sv"

  // Verification Components
  `include "uart_scoreboard.sv"
  `include "uart_coverage.sv"

  // Environment
  `include "uart_agent.sv"
  `include "uart_env.sv"

  // Test
  `include "uart_test.sv"

endpackage
