class spi_driver extends uvm_driver #(spi_xtns);
	
	`uvm_component_utils(spi_driver)
		
	function new(string name="spi_driver",uvm_component parent);
		super.new(name,parent);
	
	endfunction


	virtual spi_if.SPI_DRV_CB vif;
	
	spi_agent_config m_cfg;


	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
			`uvm_info(get_type_name,"Build Phase",UVM_LOW)

		if(!uvm_config_db #(spi_agent_config)::get(this,"","spi_agent_config",m_cfg))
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

	forever
		begin

		seq_item_port.get_next_item(req);
		drv_to_dut(req);
		seq_item_port.item_done();
	
		end
	endtask


	task drv_to_dut(spi_xtns a_h);

	logic [7:0]ctrl;
	logic lsb;
	logic cphase;
	logic cpol;

	if(!uvm_config_db #(int)::get(this,"","ctrl_reg",ctrl))
		`uvm_fatal(get_type_name,"Cannot get ctrl_reg")

	lsb=ctrl[0];
	cphase=ctrl[2];
	cpol=ctrl[3];


	@(vif.spi_drv_cb);
	
	wait(!vif.spi_drv_cb.ss);

	if(!cphase)
		vif.spi_drv_cb.miso<=lsb? a_h.miso[0]: a_h.miso[7];


	for(int i=(cphase?0:1);i<8;i++)
	begin
	
	if(cpol==cphase)
		@(negedge vif.spi_drv_cb.sclk);
	else
		@(posedge vif.spi_drv_cb.sclk);


		vif.spi_drv_cb.miso <= lsb ? a_h.miso[i] : a_h.miso[7-i];
 	end


	`uvm_info(get_type_name,$sformatf("%s",a_h.sprint()),UVM_LOW)


	endtask


endclass	

