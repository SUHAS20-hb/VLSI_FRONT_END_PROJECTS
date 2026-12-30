class apb_xtns extends uvm_sequence_item;

	`uvm_object_utils(apb_xtns)

	function new(string name="apb_xtns");
		super.new(name);
	
	endfunction

//input rand signals

logic preset_n;
rand logic [2:0]paddr;
rand logic pwrite;
logic psel;
logic penable;
rand logic [7:0]pwdata;

//output signals

logic [7:0]prdata;
logic pready;
logic pslvrr;
logic spi_int;

function void do_print(uvm_printer printer);
	super.do_print(printer);

	printer.print_field("Preset_n",this.preset_n,$bits(preset_n),UVM_BIN);

	printer.print_field("paddr",this.paddr,$bits(paddr),UVM_BIN);

	printer.print_field("pwrite",this.pwrite,$bits(pwrite),UVM_BIN);

	printer.print_field("Psel",this.psel,$bits(psel),UVM_BIN);

	printer.print_field("Penable",this.penable,$bits(penable),UVM_BIN);

	printer.print_field("Pwdata",this.pwdata,$bits(pwdata),UVM_BIN);

	printer.print_field("Prdata",this.prdata,$bits(prdata),UVM_BIN);

	printer.print_field("Pready",this.pready,$bits(pready),UVM_BIN);

	printer.print_field("Pslvrr",this.pslvrr,$bits(pslvrr),UVM_BIN);

endfunction



endclass
