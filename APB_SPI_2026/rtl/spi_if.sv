interface spi_if(input bit clock);



logic ss;
logic sclk;
logic mosi,miso;


clocking spi_drv_cb@(posedge clock);

	default input #1 output #1;
	output miso;
        input ss;
	input sclk;
	input mosi;
endclocking

clocking spi_mon_cb@(posedge clock);

	default input #1 output #1;
	input sclk;
	input mosi,ss;
	input miso;

endclocking


modport SPI_DRV_CB(clocking spi_drv_cb);
modport SPI_MON_CB(clocking spi_mon_cb);


endinterface
