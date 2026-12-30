class apb_seq_base extends uvm_sequence #(apb_xtns);
	
	`uvm_object_utils(apb_seq_base)

	function new(string name="apb_seq_base");
		super.new(name);
	
	endfunction

endclass



class apb_seq_reset extends apb_seq_base;
	
	`uvm_object_utils(apb_seq_reset)
	
	function new(string name="apb_seq_reset");
		super.new(name);
	
	endfunction

	task send_data_packet(input bit x,input bit [7:0]y,input bit [2:0]z);

	req=apb_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize with {pwrite==x;pwdata==y;paddr==z;});
				finish_item(req);


	endtask


	task body();
		
	`uvm_info(get_type_name,"Body called",UVM_LOW)
	
			begin	
			send_data_packet(1,4,0);
			send_data_packet(1,0,1);
			send_data_packet(1,2,2);
			send_data_packet(1,8,5);
			send_data_packet(0,0,3);
			end

	endtask
endclass


class apb_seq_00_lsb extends apb_seq_base;
	
	`uvm_object_utils(apb_seq_00_lsb)
	
	function new(string name="apb_seq_00_lsb");
		super.new(name);
	
	endfunction

	task send_data_packet(input bit x,input bit [7:0]y,input bit [2:0]z);
	req=apb_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize with {pwrite==x;pwdata==y;paddr==z;});
				finish_item(req);


	endtask


	task body();
		
	`uvm_info(get_type_name,"Body called",UVM_LOW)
	
			begin	
			send_data_packet(1,8'b01010001,0);
			send_data_packet(1,0,1);
			send_data_packet(1,8'b00000010,2);
			send_data_packet(1,8,5);
			send_data_packet(0,0,3);
			send_data_packet(0,0,5);
			end

	endtask
endclass


class apb_seq_01_lsb extends apb_seq_base;
	
	`uvm_object_utils(apb_seq_01_lsb)
	
	function new(string name="apb_seq_01_lsb");
		super.new(name);
	
	endfunction

	task send_data_packet(input bit x,input bit [7:0]y,input bit [2:0]z);
		req=apb_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize with {pwrite==x;pwdata==y;paddr==z;});
				finish_item(req);
			
	endtask


	task body();
		
	`uvm_info(get_type_name,"Body called",UVM_LOW)
	
			begin	
			send_data_packet(1,8'b01010101,0);
			send_data_packet(1,0,1);
			send_data_packet(1,8'b00000010,2);
			send_data_packet(1,8,5);
			send_data_packet(0,0,3);
			end

	endtask
endclass



class apb_seq_10_lsb extends apb_seq_base;
	
	`uvm_object_utils(apb_seq_10_lsb)
	
	function new(string name="apb_seq_10_lsb");
		super.new(name);
	
	endfunction

	task send_data_packet(input bit x,input bit [7:0]y,input bit [2:0]z);
	req=apb_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize with {pwrite==x;pwdata==y;paddr==z;});
				finish_item(req);
	endtask


	task body();
		
	`uvm_info(get_type_name,"Body called",UVM_LOW)
	
			begin	
			send_data_packet(1,8'b01011001,0);
			send_data_packet(1,0,1);
			send_data_packet(1,8'b00000010,2);
			send_data_packet(1,8,5);
			send_data_packet(0,0,3);
			end

	endtask
endclass



class apb_seq_11_lsb extends apb_seq_base;
	
	`uvm_object_utils(apb_seq_11_lsb)
	
	function new(string name="apb_seq_11_lsb");
		super.new(name);
	
	endfunction

	task send_data_packet(input bit x,input bit [7:0]y,input bit [2:0]z);
	req=apb_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize with {pwrite==x;pwdata==y;paddr==z;});
				finish_item(req);
			
	endtask


	task body();
		
	`uvm_info(get_type_name,"Body called",UVM_LOW)
	
			begin	
			send_data_packet(1,8'b01011101,0);
			send_data_packet(1,0,1);
			send_data_packet(1,8'b00000010,2);
			send_data_packet(1,8,5);
			send_data_packet(0,0,3);
			end

	endtask
endclass



class apb_seq_00_msb extends apb_seq_base;
	
	`uvm_object_utils(apb_seq_00_msb)
	
	function new(string name="apb_seq_00_msb");
		super.new(name);
	
	endfunction

	task send_data_packet(input bit x,input bit [7:0]y,input bit [2:0]z);
	req=apb_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize with {pwrite==x;pwdata==y;paddr==z;});
				finish_item(req);
	endtask


	task body();
		
	`uvm_info(get_type_name,"Body called",UVM_LOW)
	
			begin	
			send_data_packet(1,8'b01010000,0);
			send_data_packet(1,0,1);
			send_data_packet(1,8'b00000010,2);
			send_data_packet(1,8,5);
			send_data_packet(0,0,3);
			end

	endtask
endclass



class apb_seq_01_msb extends apb_seq_base;
	
	`uvm_object_utils(apb_seq_01_msb)
	
	function new(string name="apb_seq_01_msb");
		super.new(name);
	
	endfunction

	task send_data_packet(input bit x,input bit [7:0]y,input bit [2:0]z);
	req=apb_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize with {pwrite==x;pwdata==y;paddr==z;});
				finish_item(req);
			
	endtask


	task body();
		
	`uvm_info(get_type_name,"Body called",UVM_LOW)
	
			begin	
			send_data_packet(1,8'b01010100,0);
			send_data_packet(1,0,1);
			send_data_packet(1,8'b00000010,2);
			send_data_packet(1,8,5);
			send_data_packet(0,0,3);
			end

	endtask
endclass




class apb_seq_10_msb extends apb_seq_base;
	
	`uvm_object_utils(apb_seq_10_msb)
	
	function new(string name="apb_seq_10_msb");
		super.new(name);
	
	endfunction

	task send_data_packet(input bit x,input bit [7:0]y,input bit [2:0]z);
	req=apb_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize with {pwrite==x;pwdata==y;paddr==z;});
				finish_item(req);
			
	endtask


	task body();
		
	`uvm_info(get_type_name,"Body called",UVM_LOW)
	
			begin	
			send_data_packet(1,8'b01011000,0);
			send_data_packet(1,0,1);
			send_data_packet(1,8'b00000010,2);
			send_data_packet(1,8,5);
			send_data_packet(0,0,3);
			end

	endtask
endclass



class apb_seq_11_msb extends apb_seq_base;
	
	`uvm_object_utils(apb_seq_11_msb)
	
	function new(string name="apb_seq_11_msb");
		super.new(name);
	
	endfunction

	task send_data_packet(input bit x,input bit [7:0]y,input bit [2:0]z);
	req=apb_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize with {pwrite==x;pwdata==y;paddr==z;});
				finish_item(req);
			
	endtask


	task body();
		
	`uvm_info(get_type_name,"Body called",UVM_LOW)
	
			begin	
			send_data_packet(1,8'b01011100,0);
			send_data_packet(1,0,1);
			send_data_packet(1,8'b00000010,2);
			send_data_packet(1,8,5);
			send_data_packet(0,0,3);
			end

	endtask
endclass



class apb_seq_low_pw_mode extends apb_seq_base;

		`uvm_object_utils(apb_seq_low_pw_mode)
	
	function new(string name="apb_seq_low_pw_mode");
		super.new(name);
	
	endfunction

	task send_data_packet(input bit x,input bit [7:0]y,input bit [2:0]z);

	req=apb_xtns::type_id::create("req");
				start_item(req);
				assert(req.randomize with {pwrite==x;pwdata==y;paddr==z;});
				finish_item(req);
			
	endtask


	task body();
		
	`uvm_info(get_type_name,"Body called",UVM_LOW)
	
			begin	
			send_data_packet(1,8'b00011100,0);
			send_data_packet(1,8'b00000010,1);
			send_data_packet(1,8'b00000010,2);
			send_data_packet(1,8,5);
			send_data_packet(0,0,3);
			end

	endtask
endclass
