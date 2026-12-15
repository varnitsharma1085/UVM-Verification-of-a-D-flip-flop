class dff_txn extends uvm_sequence_item;
  rand bit d;
  bit q_obs; // Actual Q observed by the monitor

  `uvm_object_utils_begin(dff_txn)
    `uvm_field_int(d,     UVM_ALL_ON)
    `uvm_field_int(q_obs, UVM_ALL_ON)
  `uvm_object_utils_end

  function new(string name = "dff_txn");
    super.new(name);
  endfunction

  function string convert2string();
    return $sformatf("d=%0b, q_obs=%0b", d, q_obs);
  endfunction
endclass
