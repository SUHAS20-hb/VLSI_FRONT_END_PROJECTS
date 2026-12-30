class apb_spi_vtest_base extends uvm_test;

   	`uvm_component_utils(apb_spi_vtest_base)

	function new(string name = "abp_spi_vtest_base" , uvm_component parent);
		super.new(name,parent);
	endfunction

      	 apb_spi_env envh;
         apb_spi_env_config m_tb_cfg;

       	apb_agent_config m_apb_cfg[];
	spi_agent_config m_spi_cfg[];

	 int no_of_duts = 1;
         int has_apb_agent = 1;
         int has_spi_agent = 1;

	logic [7:0]ctrl=8'b01010001;

   
	function void config_apb_spi();
 	   if (has_apb_agent) 
			begin
	                m_apb_cfg = new[no_of_duts];
	
	       		 foreach(m_apb_cfg[i]) 
				begin
      		              		 m_apb_cfg[i]=apb_agent_config::type_id::create($sformatf("m_apb_cfg[%0d]", i));
			  

				if(!uvm_config_db #(virtual apb_if)::get(this,"","vif",m_apb_cfg[i].vif))
					`uvm_fatal("VIF CONFIG","cannot get()interface") 
              				  m_apb_cfg[i].is_active = UVM_ACTIVE;
	               
					 m_tb_cfg.apb_cfg[i] = m_apb_cfg[i];
                
               		 end
            		 end
	             

	   if (has_spi_agent) 
			begin
                        m_spi_cfg=new[no_of_duts];

			foreach(m_spi_cfg[i]) 
			begin
	                	 m_spi_cfg[i]=spi_agent_config::type_id::create($sformatf("m_spi_cfg[%0d]", i));
              		  if(!uvm_config_db #(virtual spi_if)::get(this,"","vif",m_spi_cfg[i].vif))
				`uvm_fatal("VIF CONFIG","cannot get interface vif") 
                			m_spi_cfg[i].is_active = UVM_ACTIVE;

		 	m_tb_cfg.spi_cfg[i] = m_spi_cfg[i];
	                
                	end
            		end

		m_tb_cfg.no_of_duts = no_of_duts;
                m_tb_cfg.has_apb_agent = has_apb_agent;
                m_tb_cfg.has_spi_agent = has_spi_agent;
        endfunction


	function void build_phase(uvm_phase phase);
			super.build_phase(phase);

                	        m_tb_cfg=apb_spi_env_config::type_id::create("m_tb_cfg");
                if(has_apb_agent)
		                m_tb_cfg.apb_cfg = new[no_of_duts];
                if(has_spi_agent)
		               m_tb_cfg.spi_cfg=new[no_of_duts];
                         config_apb_spi(); 
		 	uvm_config_db #(apb_spi_env_config)::set(this,"*","apb_spi_env_config",m_tb_cfg);
		     	


		uvm_config_db #(int)::set(this,"*","ctrl_reg",ctrl);


	`uvm_info(get_type_name,"Build phase",UVM_LOW)

		envh=apb_spi_env::type_id::create("envh", this);
	endfunction

	

	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);


	`uvm_info(get_type_name,"Connect phase",UVM_LOW)
		

	endfunction	

	function void end_of_elaboration_phase(uvm_phase phase);
		super.end_of_elaboration_phase(phase);
	
	`uvm_info(get_type_name,"EOE phase",UVM_LOW)
			uvm_top.print_topology;


	endfunction


endclass


class reset_test extends apb_spi_vtest_base;

	
   	`uvm_component_utils(reset_test)

apb_spi_virtual_sequence_reset vseqh;



	function new(string name = "reset_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh=apb_spi_virtual_sequence_reset::type_id::create("vseqh");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

		super.run_phase(phase);
		phase.raise_objection(this);
			
		vseqh.start(envh.v_sequencer);
			
		phase.drop_objection(this);
		
	endtask

endclass




class lsb_00_test extends apb_spi_vtest_base;

	
   	`uvm_component_utils(lsb_00_test)

apb_spi_virtual_sequence_00_lsb vseqh;



	function new(string name = "lsb_00_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh=apb_spi_virtual_sequence_00_lsb::type_id::create("vseqh");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

		super.run_phase(phase);
		phase.raise_objection(this);
			
		vseqh.start(envh.v_sequencer);
		#1000;	
		phase.drop_objection(this);
		
	endtask

endclass






class lsb_01_test extends apb_spi_vtest_base;

	
   	`uvm_component_utils(lsb_01_test)

apb_spi_virtual_sequence_01_lsb vseqh;



	function new(string name = "lsb_01_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh=apb_spi_virtual_sequence_01_lsb::type_id::create("vseqh");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

		super.run_phase(phase);
		phase.raise_objection(this);
			
		vseqh.start(envh.v_sequencer);
			#1000;		
		phase.drop_objection(this);
		
	endtask

endclass




class lsb_10_test extends apb_spi_vtest_base;

	
   	`uvm_component_utils(lsb_10_test)

apb_spi_virtual_sequence_10_lsb vseqh;



	function new(string name = "lsb_10_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh=apb_spi_virtual_sequence_10_lsb::type_id::create("vseqh");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

		super.run_phase(phase);
		phase.raise_objection(this);
			
		vseqh.start(envh.v_sequencer);
				#1000;	
		phase.drop_objection(this);
		
	endtask

endclass





class lsb_11_test extends apb_spi_vtest_base;

	
   	`uvm_component_utils(lsb_11_test)

apb_spi_virtual_sequence_11_lsb vseqh;



	function new(string name = "lsb_11_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh=apb_spi_virtual_sequence_11_lsb::type_id::create("vseqh");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

		super.run_phase(phase);
		phase.raise_objection(this);
			
		vseqh.start(envh.v_sequencer);
				#1000;	
		phase.drop_objection(this);
		
	endtask

endclass








class msb_00_test extends apb_spi_vtest_base;

	
   	`uvm_component_utils(msb_00_test)

apb_spi_virtual_sequence_00_msb vseqh;



	function new(string name = "msb_00_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh=apb_spi_virtual_sequence_00_msb::type_id::create("vseqh");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

		super.run_phase(phase);
		phase.raise_objection(this);
			
		vseqh.start(envh.v_sequencer);
			#1000;		
		phase.drop_objection(this);
		
	endtask

endclass






class msb_01_test extends apb_spi_vtest_base;

	
   	`uvm_component_utils(msb_01_test)

apb_spi_virtual_sequence_01_msb vseqh;


	function new(string name = "msb_01_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh=apb_spi_virtual_sequence_01_msb::type_id::create("vseqh");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

		super.run_phase(phase);
		phase.raise_objection(this);
			
		vseqh.start(envh.v_sequencer);
				#1000;	
		phase.drop_objection(this);
		
	endtask

endclass


class msb_10_test extends apb_spi_vtest_base;

	
   	`uvm_component_utils(msb_10_test)

apb_spi_virtual_sequence_10_msb vseqh;



	function new(string name = "msb_10_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh=apb_spi_virtual_sequence_10_msb::type_id::create("vseqh");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

		super.run_phase(phase);
		phase.raise_objection(this);
			
		vseqh.start(envh.v_sequencer);
			#1000;		
		phase.drop_objection(this);
		
	endtask

endclass



class msb_11_test extends apb_spi_vtest_base;

	
   	`uvm_component_utils(msb_11_test)

apb_spi_virtual_sequence_11_msb vseqh;



	function new(string name = "msb_11_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh=apb_spi_virtual_sequence_11_msb::type_id::create("vseqh");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

		super.run_phase(phase);
		phase.raise_objection(this);
			
		vseqh.start(envh.v_sequencer);
				#1000;	
		phase.drop_objection(this);
		
	endtask

endclass



class low_pw_test extends apb_spi_vtest_base;

	
   	`uvm_component_utils(low_pw_test)

apb_spi_virtual_sequence_low_pw_mode vseqh;



	function new(string name = "low_pw_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh=apb_spi_virtual_sequence_low_pw_mode::type_id::create("vseqh");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

		super.run_phase(phase);
		phase.raise_objection(this);
			
		vseqh.start(envh.v_sequencer);
				#1000;	
		phase.drop_objection(this);
		
	endtask

endclass



class combine_test extends apb_spi_vtest_base;

	
	
   	`uvm_component_utils(combine_test)

apb_spi_virtual_sequence_low_pw_mode vseqh10;
apb_spi_virtual_sequence_reset vseqh1;
apb_spi_virtual_sequence_00_lsb vseqh2;
apb_spi_virtual_sequence_01_lsb vseqh3;
apb_spi_virtual_sequence_10_lsb vseqh4;
apb_spi_virtual_sequence_11_lsb vseqh5;
apb_spi_virtual_sequence_00_msb vseqh6;
apb_spi_virtual_sequence_01_msb vseqh7;
apb_spi_virtual_sequence_10_msb vseqh8;
apb_spi_virtual_sequence_11_msb vseqh9;



	function new(string name = "combine_test" , uvm_component parent);
		super.new(name,parent);
	endfunction



	function void build_phase(uvm_phase phase);
			super.build_phase(phase);
		     	
	`uvm_info(get_type_name,"Build phase",UVM_LOW)
			
			vseqh1=apb_spi_virtual_sequence_reset::type_id::create("vseqh1");
			vseqh2=apb_spi_virtual_sequence_00_lsb::type_id::create("vseqh2");
			vseqh3=apb_spi_virtual_sequence_01_lsb::type_id::create("vseqh3");
			vseqh4=apb_spi_virtual_sequence_10_lsb::type_id::create("vseqh4");
			vseqh5=apb_spi_virtual_sequence_11_lsb::type_id::create("vseqh5");
			vseqh6=apb_spi_virtual_sequence_00_msb::type_id::create("vseqh6");
			vseqh7=apb_spi_virtual_sequence_01_msb::type_id::create("vseqh7");
			vseqh8=apb_spi_virtual_sequence_10_msb::type_id::create("vseqh8");
			vseqh9=apb_spi_virtual_sequence_11_msb::type_id::create("vseqh9");

			vseqh10=apb_spi_virtual_sequence_low_pw_mode::type_id::create("vseqh10");
	endfunction



	task run_phase(uvm_phase phase);
		
	`uvm_info(get_type_name,"Run Phase",UVM_LOW);

	super.run_phase(phase);
	phase.raise_objection(this);
		vseqh1.start(envh.v_sequencer);
		vseqh2.start(envh.v_sequencer);
		vseqh3.start(envh.v_sequencer);
		vseqh4.start(envh.v_sequencer);
		vseqh5.start(envh.v_sequencer);
		vseqh6.start(envh.v_sequencer);
		vseqh7.start(envh.v_sequencer);
		vseqh8.start(envh.v_sequencer);
		vseqh9.start(envh.v_sequencer);
		vseqh10.start(envh.v_sequencer);
			
	phase.drop_objection(this);
		
	endtask

endclass

