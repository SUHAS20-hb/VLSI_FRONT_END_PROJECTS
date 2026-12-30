class apb_spi_scoreboard extends uvm_scoreboard;

	`uvm_component_utils(apb_spi_scoreboard)


	uvm_tlm_analysis_fifo #(apb_xtns) fifo_apb;
	uvm_tlm_analysis_fifo #(spi_xtns) fifo_spi;

	


	function new(string name="apb_spi_scoreboard",uvm_component parent);
		super.new(name,parent);
		
		fifo_apb=new("fifo_apb",this);
		fifo_spi=new("fifo_spi",this);
			
	endfunction

endclass
