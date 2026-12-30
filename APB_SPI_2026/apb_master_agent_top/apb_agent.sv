class apb_agent extends uvm_agent;

	
	`uvm_component_utils(apb_agent)
	
	function new(string name="apb_agent",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	apb_sequencer seqrh;
	apb_driver drvh;
	apb_monitor monh;

	apb_agent_config m_cfg;
	
	
	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
	
		`uvm_info(get_type_name,"Build Phase",UVM_LOW)
		if(!uvm_config_db #(apb_agent_config)::get(this,"","apb_agent_config",m_cfg))
			`uvm_fatal(get_type_name,"Cannot get the config")		

		
		if(m_cfg.is_active==UVM_ACTIVE)
			begin
				drvh=apb_driver::type_id::create("drvh",this);
				seqrh=apb_sequencer::type_id::create("seqrh",this);
			end

		
		monh=apb_monitor::type_id::create("monh",this);

	endfunction


	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
			`uvm_info(get_type_name,"Connect Phase",UVM_LOW)

		if(m_cfg.is_active==UVM_ACTIVE)
			begin
				drvh.seq_item_port.connect(seqrh.seq_item_export);
			end

	endfunction



endclass

