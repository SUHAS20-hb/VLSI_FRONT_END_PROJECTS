
module top;
   	
	 import abp_spi_pkg::*;
   	import uvm_pkg::*;

  	bit clock;  
	always 
		#10 clock=!clock; 

        spi_top n1(.pclk(clock),.preset_n(in_apb.preset_n),.paddr(in_apb.paddr),.pwrite(in_apb.pwrite),.psel(in_apb.psel),.penable(in_apb.penable),.pwdata(in_apb.pwdata),.miso(in_spi.miso),.ss(in_spi.ss),.sclk(in_spi.sclk),.spi_int(in_apb.spi_int),.mosi(in_spi.mosi),.prdata(in_apb.prdata),.pready(in_apb.pready),.pslvrr(in_apb.pslvrr));


	apb_if in_apb(clock);
	spi_if in_spi(clock);
    
	  initial 
		begin

			`ifdef VCS
         		$fsdbDumpvars(0, top);
        		`endif	


			uvm_config_db #(virtual apb_if) ::set(null,"*","vif",in_apb);
			uvm_config_db #(virtual spi_if) ::set(null,"*","vif",in_spi);
			
			run_test();
		end   
endmodule

