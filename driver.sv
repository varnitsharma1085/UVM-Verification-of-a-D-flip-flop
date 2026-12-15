class dff_driver extends uvm_driver #(dff_txn);
  `uvm_component_utils(dff_driver)

  virtual dff_inf vif;

  function new(string name = "dff_driver",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    if (!uvm_config_db#(virtual dff_inf)::get(this, "", "vif", vif))
      `uvm_fatal(get_type_name(), "Virtual interface was not configured")
  endfunction

  task run_phase(uvm_phase phase);
    dff_txn txn;

    // Give the DUT a known starting input before the first active edge.
    vif.d = 1'b0;

    forever begin
      seq_item_port.get_next_item(txn);

      // Drive away from the DUT's posedge sampling edge.
      @(vif.drv_cb);
      vif.drv_cb.d <= txn.d;

      `uvm_info(get_type_name(),
                $sformatf("Drove D=%0b", txn.d), UVM_MEDIUM)

      seq_item_port.item_done();
    end
  endtask
endclass
