class spi_xtns extends uvm_sequence_item;

	`uvm_object_utils(spi_xtns)

	function new(string name="spi_xtns");
		super.new(name);
	
	endfunction

logic ss;
logic sclk;
logic [7:0] mosi;

rand logic [7:0]miso;

function void do_print(uvm_printer printer);
	super.do_print(printer);


	printer.print_field("ss",this.ss,$bits(ss),UVM_BIN);

	printer.print_field("sclk",this.sclk,$bits(sclk),UVM_BIN);

	printer.print_field("miso",this.miso,$bits(miso),UVM_BIN);

	printer.print_field("mosi",this.mosi,$bits(mosi),UVM_BIN);



endfunction


endclass
