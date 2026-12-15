class dff_env extends uvm_env;
  `uvm_component_utils(dff_env)

  dff_agent      agnt;
  dff_scoreboard sbh;

  function new(string name = "dff_env",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agnt = dff_agent     ::type_id::create("agnt", this);
    sbh  = dff_scoreboard::type_id::create("sbh", this);
  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);
    agnt.monh.mon_ap.connect(sbh.sb_imp);
  endfunction
endclass
