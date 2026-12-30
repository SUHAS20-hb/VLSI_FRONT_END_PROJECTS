class apb_spi_virtual_sequencer extends uvm_sequencer#(uvm_sequence_item);

	`uvm_component_utils(apb_spi_virtual_sequencer)


	function new(string name="apb_spi_virtual_sequencer",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	apb_sequencer apb_seqrh[];
	spi_sequencer spi_seqrh[];

	apb_spi_env_config m_cfg;

	function void build_phase(uvm_phase phase);
	`uvm_info(get_type_name,"Build Phase",UVM_LOW)

	  if(!uvm_config_db #(apb_spi_env_config)::get(this,"","apb_spi_env_config",m_cfg))
		`uvm_fatal(get_type_name,"cannot get it?")
    		 super.build_phase(phase);

		apb_seqrh=new[m_cfg.no_of_duts];
		spi_seqrh=new[m_cfg.no_of_duts];
    		
	endfunction


endclass
