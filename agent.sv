class dff_agent extends uvm_agent;
  `uvm_component_utils(dff_agent)

  dff_driver    drvh;
  dff_monitor   monh;
  dff_sequencer seqrh;

  function new(string name = "dff_agent",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    drvh  = dff_driver   ::type_id::create("drvh", this);
    monh  = dff_monitor  ::type_id::create("monh", this);
    seqrh = dff_sequencer::type_id::create("seqrh", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    drvh.seq_item_port.connect(seqrh.seq_item_export);
  endfunction
endclass
