class dff_sequence extends uvm_sequence #(dff_txn);
  `uvm_object_utils(dff_sequence)

  function new(string name = "dff_sequence");
    super.new(name);
  endfunction

  task body();
    dff_txn txn;

    repeat (10) begin
      txn = dff_txn::type_id::create("txn");

      start_item(txn);
      if (!txn.randomize())
        `uvm_fatal(get_type_name(), "Transaction randomization failed")
      finish_item(txn);

      `uvm_info(get_type_name(),
                $sformatf("Sent transaction: %s", txn.convert2string()),
                UVM_MEDIUM)
    end
  endtask
endclass
