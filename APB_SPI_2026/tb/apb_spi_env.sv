class apb_spi_env extends uvm_env;


	`uvm_component_utils(apb_spi_env)

	function new(string name="apb_spi_env",uvm_component parent);
		super.new(name,parent);

	endfunction

apb_agent_top apb_top[];
spi_agent_top spi_top[];

apb_spi_virtual_sequencer v_sequencer;

apb_spi_scoreboard sb[];

apb_spi_env_config m_cfg;


function void build_phase(uvm_phase phase);
		super.build_phase(phase);

	`uvm_info(get_type_name,"Build Phase",UVM_LOW)
	
		if(!uvm_config_db #(apb_spi_env_config) ::get(this,"","apb_spi_env_config",m_cfg))
			`uvm_fatal(get_type_name,"Cannot get config")

		building_agt_top_and_setting_agt_config;

endfunction



function void connect_phase(uvm_phase phase);
	super.connect_phase(phase);
	`uvm_info(get_type_name,"Connect Phase",UVM_LOW)

              connection_of_vseqrh_sb;
endfunction





function void building_agt_top_and_setting_agt_config;


		if(m_cfg.has_apb_agent)
		begin
			apb_top=new[m_cfg.no_of_duts];
			

			foreach(apb_top[i])
			begin
				uvm_config_db #(apb_agent_config)::set(this,$sformatf("apb_top[%0d]*",i),"apb_agent_config",m_cfg.apb_cfg[i]);

			apb_top[i]=apb_agent_top::type_id::create($sformatf("apb_top[%0d]",i),this);

			end

		end 		
		

		if(m_cfg.has_spi_agent)
		begin
			spi_top=new[m_cfg.no_of_duts];
			

			foreach(spi_top[i])
			begin
				uvm_config_db #(spi_agent_config)::set(this,$sformatf("spi_top[%0d]*",i),"spi_agent_config",m_cfg.spi_cfg[i]);

			spi_top[i]=spi_agent_top::type_id::create($sformatf("spi_top[%0d]",i),this);

			end

		end 	

		
		if(m_cfg.has_virtual_sequencer)
		begin
			v_sequencer=apb_spi_virtual_sequencer::type_id::create("v_sequencer",this);
		end


		if(m_cfg.has_scoreboard)
		begin
	
		sb=new[m_cfg.no_of_duts];
			foreach(sb[i])
				 sb[i]=apb_spi_scoreboard::type_id::create($sformatf("sb[%0d]",i),this);
		end



endfunction

function void connection_of_vseqrh_sb;

	if(m_cfg.has_virtual_sequencer) 
	       begin
				if(m_cfg.has_apb_agent)
					begin
					foreach(apb_top[i])	
			 			v_sequencer.apb_seqrh[i] = apb_top[i].agnth.seqrh;
					end		


                       		if(m_cfg.has_spi_agent)
				begin
					foreach(spi_top[i])
						v_sequencer.spi_seqrh[i] = spi_top[i].agnth.seqrh;
                       		 end

                end
		
   	if(m_cfg.has_scoreboard) 
		begin
    		
			if(m_cfg.has_apb_agent)
			begin
			foreach(apb_top[i])
				 apb_top[i].agnth.monh.monitor_port.connect(sb[i].fifo_apb.analysis_export);
			end
			
			if(m_cfg.has_spi_agent)
			begin
			foreach(spi_top[i])
				 spi_top[i].agnth.monh.monitor_port.connect(sb[i].fifo_spi.analysis_export);

			end
		end


endfunction

endclass	
