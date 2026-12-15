class dff_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(dff_scoreboard)

  uvm_analysis_imp #(dff_txn, dff_scoreboard) sb_imp;

  int total_txns = 0;
  int pass_count = 0;
  int fail_count = 0;

  function new(string name = "dff_scoreboard",
               uvm_component parent = null);
    super.new(name, parent);
    sb_imp = new("sb_imp", this);
  endfunction

  // Called automatically whenever the monitor writes a transaction.
  function void write(dff_txn txn);
    bit expected_q;

    total_txns++;

    // DFF reference model: after the active edge, Q must equal sampled D.
    expected_q = txn.d;

    if (txn.q_obs === expected_q) begin
      pass_count++;
      `uvm_info(get_type_name(),
                $sformatf("PASS: expected Q=%0b, observed Q=%0b",
                          expected_q, txn.q_obs), UVM_LOW)
    end
    else begin
      fail_count++;
      `uvm_error(get_type_name(),
                 $sformatf("FAIL: expected Q=%0b, observed Q=%0b, D=%0b",
                           expected_q, txn.q_obs, txn.d))
    end
  endfunction

  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info(get_type_name(),
              $sformatf("SUMMARY: total=%0d pass=%0d fail=%0d",
                        total_txns, pass_count, fail_count), UVM_NONE)
    if (fail_count != 0)
      `uvm_error(get_type_name(), "DFF verification completed with failures")
  endfunction
endclass
