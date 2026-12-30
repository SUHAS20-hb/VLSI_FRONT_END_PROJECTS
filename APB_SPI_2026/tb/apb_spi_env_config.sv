class apb_spi_env_config extends uvm_object;

	`uvm_object_utils(apb_spi_env_config)

	
	function new(string name="apb_spi_env_config");
		super.new(name);
	
	endfunction


bit has_scoreboard=1;
bit has_apb_agent=1;
bit has_spi_agent=1;
bit has_virtual_sequencer=1;

int no_of_trans=10;

int no_of_duts=1;

apb_agent_config apb_cfg[];
spi_agent_config spi_cfg[];

	

endclass
