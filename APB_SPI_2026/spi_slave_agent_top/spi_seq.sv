class spi_seq_base extends uvm_sequence #(spi_xtns);
	
	`uvm_object_utils(spi_seq_base)

	function new(string name="spi_seq_base");
		super.new(name);
	
	endfunction

endclass



class spi_seq_reset extends spi_seq_base;
	
	`uvm_object_utils(spi_seq_reset)
	
	function new(string name="spi_seq_reset");
		super.new(name);
	
	endfunction

	task body();
	
	`uvm_info(get_type_name,"Body called",UVM_LOW)

		
		repeat(1)
			begin
			req=spi_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize);
				finish_item(req);
			end

	endtask
endclass


