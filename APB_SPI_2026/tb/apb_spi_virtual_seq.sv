class apb_spi_virtual_sequence_base extends uvm_sequence #(uvm_sequence_item);


	`uvm_object_utils(apb_spi_virtual_sequence_base)

	function new(string name="apb_spi_virtual_sequence");
		super.new(name);

	endfunction

apb_sequencer apb_seqrh[];
spi_sequencer spi_seqrh[];

apb_spi_virtual_sequencer vsqrh;

apb_spi_env_config m_cfg;

	task body();

		 if(!uvm_config_db #(apb_spi_env_config)::get(null,get_full_name,"apb_spi_env_config",m_cfg))
			`uvm_fatal(get_type_name,"Cannot get config")
  
			apb_seqrh=new[m_cfg.no_of_duts];
			spi_seqrh=new[m_cfg.no_of_duts];


 			assert($cast(vsqrh,m_sequencer)) 
			else 
			begin
   				 `uvm_error("BODY", "Error in $cast of virtual sequencer")
			end

		if(m_cfg.has_apb_agent)
			begin
				foreach(apb_seqrh[i])
					apb_seqrh[i]=vsqrh.apb_seqrh[i];
			end

		if(m_cfg.has_spi_agent)
			begin
				foreach(spi_seqrh[i])
					spi_seqrh[i]=vsqrh.spi_seqrh[i];
			end
 
	endtask

endclass



class apb_spi_virtual_sequence_reset extends apb_spi_virtual_sequence_base;


apb_seq_reset apb_reset_seqh;
spi_seq spi_seqh;

	`uvm_object_utils(apb_spi_virtual_sequence_reset)

	function new(string name="apb_spi_virtual_sequence_reset");
		super.new(name);

	endfunction



task body();
	super.body();
	apb_reset_seqh=apb_seq_reset::type_id::create("apb_reset_seqh");
	spi_seqh=spi_seq::type_id::create("spi_reset_seqh");

	`uvm_info(get_type_name,"Body called",UVM_LOW);
	foreach(apb_seqrh[i])
	begin
		apb_reset_seqh.start(apb_seqrh[i]);
	end


	foreach(spi_seqrh[i])
		spi_seqh.start(spi_seqrh[i]);

endtask


endclass




class apb_spi_virtual_sequence_00_lsb extends apb_spi_virtual_sequence_base;
apb_seq_00_lsb s_00_lsb;
spi_seq spi_seqh;

	`uvm_object_utils(apb_spi_virtual_sequence_00_lsb)

	function new(string name="apb_spi_virtual_sequence_00_lsb");
		super.new(name);

	endfunction


task body();
	super.body();

	s_00_lsb=apb_seq_00_lsb::type_id::create("s_00_lsb");
	spi_seqh=spi_seq::type_id::create("spi_reset_seqh");


	`uvm_info(get_type_name,"Body called",UVM_LOW);

fork
	foreach(apb_seqrh[i])
		begin
		s_00_lsb.start(apb_seqrh[i]);
		end
	
	foreach(spi_seqrh[i])
		spi_seqh.start(spi_seqrh[i]);

join

endtask
endclass




class apb_spi_virtual_sequence_01_lsb extends apb_spi_virtual_sequence_base;
apb_seq_01_lsb s_01_lsb;


	`uvm_object_utils(apb_spi_virtual_sequence_01_lsb)

	function new(string name="apb_spi_virtual_sequence_01_lsb");
		super.new(name);

	endfunction

	spi_seq spi_seqh;


task body();
	super.body();

	s_01_lsb=apb_seq_01_lsb::type_id::create("s_01_lsb");
	spi_seqh=spi_seq::type_id::create("spi_reset_seqh");

	`uvm_info(get_type_name,"Body called",UVM_LOW);

fork
	foreach(apb_seqrh[i])
		begin
		s_01_lsb.start(apb_seqrh[i]);
		end
	
	foreach(spi_seqrh[i])
		spi_seqh.start(spi_seqrh[i]);

join


endtask
endclass


class apb_spi_virtual_sequence_10_lsb extends apb_spi_virtual_sequence_base;
apb_seq_10_lsb s_10_lsb;
spi_seq spi_seqh;

	`uvm_object_utils(apb_spi_virtual_sequence_10_lsb)

	function new(string name="apb_spi_virtual_sequence_10_lsb");
		super.new(name);

	endfunction

task body();
	super.body();

	s_10_lsb=apb_seq_10_lsb::type_id::create("s_10_lsb");
	spi_seqh=spi_seq::type_id::create("spi_seqh");


	`uvm_info(get_type_name,"Body called",UVM_LOW);

fork
	foreach(apb_seqrh[i])
		begin
		s_10_lsb.start(apb_seqrh[i]);
		end

	foreach(spi_seqrh[i])
		spi_seqh.start(spi_seqrh[i]);

join
endtask
endclass


class apb_spi_virtual_sequence_11_lsb extends apb_spi_virtual_sequence_base;
apb_seq_11_lsb s_11_lsb;
spi_seq spi_seqh;

	`uvm_object_utils(apb_spi_virtual_sequence_11_lsb)

	function new(string name="apb_spi_virtual_sequence_11_lsb");
		super.new(name);

	endfunction

task body();
	super.body();

	s_11_lsb=apb_seq_11_lsb::type_id::create("s_11_lsb");
	spi_seqh=spi_seq::type_id::create("spi_seqh");



	`uvm_info(get_type_name,"Body called",UVM_LOW);

fork
	foreach(apb_seqrh[i])
		begin
		s_11_lsb.start(apb_seqrh[i]);
		end

	foreach(spi_seqrh[i])
		spi_seqh.start(spi_seqrh[i]);


join

endtask
endclass




class apb_spi_virtual_sequence_00_msb extends apb_spi_virtual_sequence_base;
apb_seq_00_msb s_00_msb;
spi_seq spi_seqh;

	`uvm_object_utils(apb_spi_virtual_sequence_00_msb)

	function new(string name="apb_spi_virtual_sequence_00_msb");
		super.new(name);

	endfunction

task body();
	super.body();

	s_00_msb=apb_seq_00_msb::type_id::create("s_00_msb");
	spi_seqh=spi_seq::type_id::create("spi_seqh");

	`uvm_info(get_type_name,"Body called",UVM_LOW);

fork
	foreach(apb_seqrh[i])
		begin
		s_00_msb.start(apb_seqrh[i]);
		end

	foreach(spi_seqrh[i])
		spi_seqh.start(spi_seqrh[i]);
	

join

endtask
endclass



class apb_spi_virtual_sequence_01_msb extends apb_spi_virtual_sequence_base;
apb_seq_01_msb s_01_msb;
spi_seq spi_seqh;

	`uvm_object_utils(apb_spi_virtual_sequence_01_msb)

	function new(string name="apb_spi_virtual_sequence_01_msb");
		super.new(name);

	endfunction

task body();
	super.body();

	s_01_msb=apb_seq_01_msb::type_id::create("s_01_msb");
	spi_seqh=spi_seq::type_id::create("spi_seqh");


	`uvm_info(get_type_name,"Body called",UVM_LOW);

fork
	foreach(apb_seqrh[i])
		begin
		s_01_msb.start(apb_seqrh[i]);
		end

	foreach(spi_seqrh[i])
		spi_seqh.start(spi_seqrh[i]);


join

endtask
endclass

class apb_spi_virtual_sequence_10_msb extends apb_spi_virtual_sequence_base;
apb_seq_10_msb s_10_msb;
spi_seq spi_seqh;

	`uvm_object_utils(apb_spi_virtual_sequence_10_msb)

	function new(string name="apb_spi_virtual_sequence_10_msb");
		super.new(name);

	endfunction

task body();
	super.body();

	s_10_msb=apb_seq_10_msb::type_id::create("s_10_msb");
	spi_seqh=spi_seq::type_id::create("spi_seqh");


	`uvm_info(get_type_name,"Body called",UVM_LOW);

fork
	foreach(apb_seqrh[i])
		begin
		s_10_msb.start(apb_seqrh[i]);
		end

	foreach(spi_seqrh[i])
		spi_seqh.start(spi_seqrh[i]);

join

endtask
endclass

class apb_spi_virtual_sequence_11_msb extends apb_spi_virtual_sequence_base;
apb_seq_11_msb s_11_msb;
spi_seq spi_seqh;

	`uvm_object_utils(apb_spi_virtual_sequence_11_msb)

	function new(string name="apb_spi_virtual_sequence_11_msb");
		super.new(name);

	endfunction

task body();
	super.body();

	s_11_msb=apb_seq_11_msb::type_id::create("s_11_msb");
	spi_seqh=spi_seq::type_id::create("spi_seqh");


	`uvm_info(get_type_name,"Body called",UVM_LOW);

fork
	foreach(apb_seqrh[i])
		begin
		s_11_msb.start(apb_seqrh[i]);
		end
	foreach(spi_seqrh[i])
		spi_seqh.start(spi_seqrh[i]);


join

endtask
endclass



class apb_spi_virtual_sequence_low_pw_mode extends apb_spi_virtual_sequence_base;
apb_seq_low_pw_mode s_low_pw;
spi_seq spi_seqh;

	`uvm_object_utils(apb_spi_virtual_sequence_low_pw_mode)

	function new(string name="apb_spi_virtual_sequence_low_pw_mode");
		super.new(name);

	endfunction

task body();
	super.body();

	s_low_pw=apb_seq_low_pw_mode::type_id::create("s_low_pw");
	spi_seqh=spi_seq::type_id::create("spi_seqh");

	`uvm_info(get_type_name,"Body called",UVM_LOW);

fork
	foreach(apb_seqrh[i])
		begin
		s_low_pw.start(apb_seqrh[i]);
		end

	foreach(spi_seqrh[i])
		spi_seqh.start(spi_seqrh[i]);
	

join

endtask
endclass


