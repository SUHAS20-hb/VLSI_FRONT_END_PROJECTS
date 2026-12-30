interface apb_if(input bit clock);

//driving signals

logic preset_n;
logic [2:0]paddr;
logic pwrite;
logic psel;
logic penable;
logic [7:0]pwdata;

//monitoring signals

logic [7:0]prdata;
logic pready;
logic pslvrr;
logic spi_int;

clocking apb_drv_cb@(posedge clock);

	default input #1 output #1;

	output preset_n;
	output pwrite;
	output psel,penable; 
	output paddr;
	output pwdata;

	input prdata;
	input pslvrr,pready;
	input spi_int;

endclocking

clocking apb_mon_cb@(posedge clock);
	
	default input #1;

	input preset_n;
	input psel,penable; 
	input paddr;
	input pwdata;
	input pwrite;
	input prdata;
	input pready,pslvrr;
	input spi_int;


endclocking

modport APB_DRV_CB(clocking apb_drv_cb);
modport APB_MON_CB(clocking apb_mon_cb);

endinterface
