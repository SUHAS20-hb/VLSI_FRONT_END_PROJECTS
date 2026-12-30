class spi_agent_top extends uvm_env;
	
	`uvm_component_utils(spi_agent_top)
	
	function new(string name="spi_agent_top",uvm_component parent);
		super.new(name,parent);
	
	endfunction

	spi_agent agnth;


	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
			`uvm_info(get_type_name,"Build Phase",UVM_LOW)

		agnth=spi_agent::type_id::create("agnth",this);
	endfunction


endclass
		

