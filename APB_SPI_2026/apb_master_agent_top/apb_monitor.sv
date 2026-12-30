class apb_monitor extends uvm_monitor;
	
	`uvm_component_utils(apb_monitor)
	
	apb_agent_config m_cfg;

	virtual apb_if.APB_MON_CB vif;
	
	uvm_analysis_port #(apb_xtns) monitor_port;


	function new(string name="apb_monitor",uvm_component parent);
		super.new(name,parent);	
		
		monitor_port=new("monitor_port",this);
	endfunction


	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
			`uvm_info(get_type_name,"Build Phase",UVM_LOW)

	
		if(!uvm_config_db #(apb_agent_config)::get(this,"","apb_agent_config",m_cfg))
			`uvm_fatal(get_type_name,"Cannot get the config")

	endfunction

	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
				`uvm_info(get_type_name,"Connect Phase",UVM_LOW)

		vif=m_cfg.vif;
	endfunction



	task run_phase(uvm_phase phase);
		super.run_phase(phase);
		`uvm_info(get_type_name,"RUN Phase",UVM_LOW)

	forever 
		begin
			collect_data();
		end
	endtask



	task collect_data();
		
		apb_xtns tr;

//	repeat(2)
//	@(vif.apb_mon_cb);

	wait(!vif.apb_mon_cb.preset_n);

//	repeat(3)
//	 @(vif.apb_mon_cb);
		begin

      		if (vif.apb_mon_cb.psel && vif.apb_mon_cb.penable && vif.apb_mon_cb.pready)
			 begin
      			 	 tr = apb_xtns::type_id::create("tr");


				tr.preset_n=vif.apb_mon_cb.preset_n;
		 		tr.psel=vif.apb_mon_cb.psel;
				tr.penable=vif.apb_mon_cb.penable;

       				 tr.paddr  = vif.apb_mon_cb.paddr;
        			 tr.pwrite = vif.apb_mon_cb.pwrite;
									

				tr.pready=vif.apb_mon_cb.pready;
				tr.pslvrr=vif.apb_mon_cb.pslvrr;



       				 if (vif.apb_mon_cb.pwrite)
         				 tr.pwdata = vif.apb_mon_cb.pwdata;
        			 else
         				 tr.prdata = vif.apb_mon_cb.prdata;

				monitor_port.write(tr);
		//	tr.print();
			`uvm_info(get_type_name,$sformatf("%s",tr.sprint()),UVM_LOW)

			end

		end

	endtask
	

endclass
