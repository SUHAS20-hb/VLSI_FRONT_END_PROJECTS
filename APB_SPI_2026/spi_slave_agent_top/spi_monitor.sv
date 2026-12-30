class spi_monitor extends uvm_monitor;
	
	`uvm_component_utils(spi_monitor)
	
	spi_agent_config m_cfg;

	virtual spi_if.SPI_MON_CB vif;
	
	uvm_analysis_port #(spi_xtns) monitor_port;


	function new(string name="spi_monitor",uvm_component parent);
		super.new(name,parent);	
		
		monitor_port=new("monitor_port",this);
	endfunction


	function void build_phase(uvm_phase phase);
		super.build_phase(phase);
		`uvm_info(get_type_name,"Build Phase",UVM_LOW)

		if(!uvm_config_db #(spi_agent_config)::get(this,"","spi_agent_config",m_cfg))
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
		
	spi_xtns h1;


	logic [7:0]ctrl;
	logic lsb;
	logic cphase;
	logic cpol;

	if(!uvm_config_db #(int)::get(this,"","ctrl_reg",ctrl))
		`uvm_fatal(get_type_name,"Cannot get ctrl_reg")
	
	lsb=ctrl[0];
	cphase=ctrl[2];
	cpol=ctrl[3];

		h1=spi_xtns::type_id::create("h1");
	


   		wait(!vif.spi_mon_cb.ss);

   		for(int i=0; i<8; i++)
   		begin

        				if(cpol == cphase)
					begin
         					@(posedge vif.spi_mon_cb.sclk);
       						if(lsb)
       						begin
           						 h1.mosi[i] = vif.spi_mon_cb.mosi;
           					 	 h1.miso[i] = vif.spi_mon_cb.miso;
							 h1.ss   = vif.spi_mon_cb.ss;
  		  					 h1.sclk = vif.spi_mon_cb.sclk;

     						end
						else
       						begin
          						h1.mosi[7-i] = vif.spi_mon_cb.mosi;
            						h1.miso[7-i] = vif.spi_mon_cb.miso;
							h1.ss   = vif.spi_mon_cb.ss;
  							h1.sclk = vif.spi_mon_cb.sclk;

       				 		end
					end
       					else
					begin
           					@(negedge vif.spi_mon_cb.sclk);
						if(lsb)
       						begin
           					 	h1.mosi[i] = vif.spi_mon_cb.mosi;
           						h1.miso[i] = vif.spi_mon_cb.miso;
							h1.ss   = vif.spi_mon_cb.ss;
  							h1.sclk = vif.spi_mon_cb.sclk;

     						end
						else
       						begin
          						h1.mosi[7-i] = vif.spi_mon_cb.mosi;
            						h1.miso[7-i] = vif.spi_mon_cb.miso;
							h1.ss   = vif.spi_mon_cb.ss;
  		 					h1.sclk = vif.spi_mon_cb.sclk;

       				 		end

  					end
		end

   		 
		`uvm_info(get_type_name,$sformatf("%s",h1.sprint()),"UVM_LOW");

		monitor_port.write(h1);
	
		
	endtask
	

endclass
