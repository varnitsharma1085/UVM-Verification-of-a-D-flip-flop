class dff_monitor extends uvm_monitor;
  `uvm_component_utils(dff_monitor)

  virtual dff_inf vif;
  uvm_analysis_port #(dff_txn) mon_ap;

  function new(string name = "dff_monitor",
               uvm_component parent = null);
    super.new(name, parent);
    mon_ap = new("mon_ap", this);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual dff_inf)::get(this, "", "vif", vif))
      `uvm_fatal(get_type_name(), "Virtual interface was not configured")
  endfunction

  task run_phase(uvm_phase phase);
    dff_txn txn;

    forever begin
      @(posedge vif.clk);

      // Waiting until the DUT's nonblocking assignment to Q has updated.
      

      txn = dff_txn::type_id::create("txn", this);
      txn.d     = vif.d;
      txn.q_obs = vif.q;

      `uvm_info(get_type_name(),
                $sformatf("Observed D=%0b, Q=%0b", txn.d, txn.q_obs),
                UVM_MEDIUM)

      mon_ap.write(txn);
    end
  endtask
endclass
