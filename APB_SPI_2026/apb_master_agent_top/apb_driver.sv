class apb_driver extends uvm_driver #(apb_xtns);
	
	`uvm_component_utils(apb_driver)
		
	function new(string name="apb_driver",uvm_component parent);
		super.new(name,parent);
	
	endfunction


	virtual apb_if.APB_DRV_CB vif;
	
	apb_agent_config m_cfg;


	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
			`uvm_info(get_type_name,"Build Phase",UVM_LOW)

		if(!uvm_config_db #(apb_agent_config)::get(this,"","apb_agent_config",m_cfg))
			`uvm_fatal(get_type_name,"cannot get the config")

	endfunction

	
	function void connect_phase(uvm_phase phase);
		super.connect_phase(phase);
				`uvm_info(get_type_name,"Connect Phase",UVM_LOW)

			vif=m_cfg.vif;
	endfunction


	task run_phase(uvm_phase phase);
		super.run_phase(phase);
	`uvm_info(get_type_name,"RUN Phase",UVM_LOW)
	//	reset;
	
	forever
		begin
		seq_item_port.get_next_item(req);
		drv_to_dut(req);
		seq_item_port.item_done();
	
		end
	endtask


	task drv_to_dut(apb_xtns a_h);

	 @(vif.apb_drv_cb);
		vif.apb_drv_cb.preset_n<=1;

      // APB IDLE
      @(vif.apb_drv_cb);
     		 vif.apb_drv_cb.psel    <= 0;
     		 vif.apb_drv_cb.penable <= 0;

      // APB SETUP
      @(vif.apb_drv_cb);
     		 vif.apb_drv_cb.psel    <= 1;
     		 vif.apb_drv_cb.penable <= 0;
     		 vif.apb_drv_cb.paddr   <= a_h.paddr;
      	         vif.apb_drv_cb.pwrite  <= a_h.pwrite;
     		 vif.apb_drv_cb.pwdata  <= a_h.pwdata;

      // APB ACCESS
      @(vif.apb_drv_cb);
     		 vif.apb_drv_cb.penable <= 1;

      do begin
    	  @(vif.apb_drv_cb);
  	   end while (!vif.apb_drv_cb.pready);
	
//	wait(!vif.apb_drv_cb.pready);

   // APB IDLE
      @(vif.apb_drv_cb);
     		 vif.apb_drv_cb.psel    <= 0;
     		 vif.apb_drv_cb.penable <= 0;


     	
	`uvm_info(get_type_name,$sformatf("%s",a_h.sprint()),UVM_LOW)
	//a_h.print();
	endtask



	task reset;
			//RESET
	@(vif.apb_drv_cb);
		vif.apb_drv_cb.preset_n<=0;

	@(vif.apb_drv_cb);
		vif.apb_drv_cb.preset_n<=1;

	endtask




endclass	
	
	
	

