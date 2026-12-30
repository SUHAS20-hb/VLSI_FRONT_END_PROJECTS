package abp_spi_pkg;


	import uvm_pkg::*;

	`include "uvm_macros.svh"

	`include "apb_xtns.sv"
	`include "apb_agent_config.sv"
	`include "apb_driver.sv"
	`include "apb_monitor.sv"
	`include "apb_sequencer.sv"
	`include "apb_seq.sv"
	`include "apb_agent.sv"
	`include "apb_agent_top.sv"


	`include "spi_xtns.sv"
	`include "spi_agent_config.sv"
	`include "spi_driver.sv"
	`include "spi_monitor.sv"
	`include "spi_sequencer.sv"
	`include "spi_seq.sv"
	`include "spi_agent.sv"
	`include "spi_agent_top.sv"


	`include "apb_spi_env_config.sv"
	`include "apb_spi_scoreboard.sv"
	`include "apb_spi_virtual_sequencer.sv"
	`include "apb_spi_virtual_seq.sv"
	`include "apb_spi_env.sv"

	`include "apb_spi_vtest.sv"
endpackage
