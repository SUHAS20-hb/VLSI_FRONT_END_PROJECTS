#Makefile for UVM Testbench - Lab 10

# SIMULATOR = Questa for Mentor's Questasim
# SIMULATOR = VCS for Synopsys's VCS

# ----------------------------- END of Definitions for Synopsys's VCS Specific Targets -------------------------------#


SIMULATOR = Questa

FSDB_PATH=/home/cad/eda/SYNOPSYS/verdi_vX-2025.06/verdi/X-2025.06/share/PLI/VCS/LINUX64


RTL= ../rtl/*
work= work #library name
SVTB1= ../tb/top.sv
INC = +incdir+../tb +incdir+../test +incdir+../apb_master_agent_top +incdir+../spi_slave_agent_top
SVTB2 = ../test/apb_spi_pkg.sv
VSIMOPT= -vopt -voptargs=+acc 
VSIMCOV= -coverage -sva 
VSIMBATCH1= -c -do  " log -r /* ;coverage save -onexit mem_cov1;run -all; exit"
VSIMBATCH2= -c -do  " log -r /* ;coverage save -onexit mem_cov2;run -all; exit"
VSIMBATCH3= -c -do  " log -r /* ;coverage save -onexit mem_cov3;run -all; exit"
VSIMBATCH4= -c -do  " log -r /* ;coverage save -onexit mem_cov4;run -all; exit"



clean : clean_$(SIMULATOR)
sv_cmp : sv_cmp_$(SIMULATOR)
run_base_test : run_base_test_$(SIMULATOR)
run_reset_test : run_reset_test_$(SIMULATOR)
run_lsb_00_test : run_lsb_00_test_$(SIMULATOR)
run_lsb_01_test : run_lsb_01_test_$(SIMULATOR)
run_lsb_10_test : run_lsb_10_test_$(SIMULATOR)
run_lsb_11_test : run_lsb_11_test_$(SIMULATOR)
run_msb_00_test : run_msb_00_test_$(SIMULATOR)
run_msb_01_test : run_msb_01_test_$(SIMULATOR)
run_msb_10_test : run_msb_10_test_$(SIMULATOR)
run_msb_11_test : run_msb_11_test_$(SIMULATOR)
run_lp_test : run_lp_test_$(SIMULATOR)
run_cb_test : run_cb_test_$(SIMULATOR)



view_reset : view_reset_$(SIMULATOR)
view_lsb_00 : view_lsb_00_$(SIMULATOR)
view_lsb_01 : view_lsb_01_$(SIMULATOR)
view_lsb_10 : view_lsb_10_$(SIMULATOR)
view_lsb_11 : view_lsb_11_$(SIMULATOR)
view_msb_00 : view_msb_00_$(SIMULATOR)
view_msb_01 : view_msb_01_$(SIMULATOR)
view_msb_10 : view_msb_10_$(SIMULATOR)
view_msb_11 : view_msb_11_$(SIMULATOR)
view_lp : view_lp_$(SIMULATOR)
view_cb : view_cb_$(SIMULATOR)

regress : regress_$(SIMULATOR)
report : report_$(SIMULATOR)
cov : cov_$(SIMULATOR)



help : 
	@echo =============================================================================================================
	@echo "! USAGE   	--  make target                  						!"
	@echo "! clean   	=>  clean the earlier log and intermediate files.  				!"
	@echo "! sv_cmp    	=>  Create library and compile the code.           				!"
	@echo "! run_base_test	=>  clean, compile & run the simulation for in batch mode.	         	!" 
	@echo "! run_lsb_00_test =>  clean, compile & run the simulation for in batch mode.			!" 
	@echo "! run_lsb_01_test =>  clean, compile & run the simulation for in batch mode.			!"
	@echo "! run_lsb_10_test =>  clean, compile & run the simulation for in batch mode.			!"
	@echo "! run_lsb_11_test =>  clean, compile & run the simulation for in batch mode.			!"
	@echo "! run_msb_00_test =>  clean, compile & run the simulation for in batch mode.			!"
	@echo "! run_msb_01_test =>  clean, compile & run the simulation for in batch mode.			!"
	@echo "! run_msb_10_test =>  clean, compile & run the simulation for in batch mode.			!"
	@echo "! run_msb_11_test =>  clean, compile & run the simulation for in batch mode.			!"
	@echo "! run_lp_test =>  clean, compile & run the simulation for in batch mode.		        	!"
	@echo "! run_cb_test =>  clean, compile & run the simulation for in batch mode.		  		!"
	@echo "! view_reset =>  To view the waveform of reset_test						!"
	@echo "! view_lsb_00 =>  To view the waveform of lsb00_test	    					!" 
	@echo "! view_lsb_01 =>  To view the waveform of lsb01_test	    					!" 
	@echo "! view_lsb_10 =>  To view the waveform of lsb10_test 	  					!" 
	@echo "! view_lsb_11 =>  To view the waveform of lsb11_test 						!" 
	@echo "! view_msb_00 =>  To view the waveform of msb00_test 						!" 
	@echo "! view_msb_01 =>  To view the waveform of msb01_test 						!" 
	@echo "! view_msb_10 =>  To view the waveform of msb10_test 						!" 
	@echo "! view_msb_11 =>  To view the waveform of msb11_test 						!" 
	@echo "! view_lp =>  To view the waveform of lp_test 							!" 
	@echo "! view_cb =>  To view the waveform of cb_test 							!" 
	@echo "! regress    =>  clean, compile and run all testcases in batch mode.		    		!"
	@echo "! report     =>  To merge coverage reports for all testcases and  convert to html format.	!"
	@echo "! cov        =>  To open merged coverage report in html format.					!"
	@echo ====================================================================================================================






#make changes in vsimbatch 






#---------------------------------------------------------------------------------------------------------------------#


	                 	#----------------------Questa--------------------#


#---------------------------------------------------------------------------------------------------------------------#


sv_cmp_Questa:
	vlib $(work)
	vmap work $(work)
	vlog -work $(work) $(RTL) $(INC) $(SVTB2) $(SVTB1) 	
	
run_base_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file.wlf -l test.log  -sv_seed random  work.top +UVM_TESTNAME=apb_spi_vtest_base +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov

run_reset_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file1.wlf -l test1.log  -sv_seed random  work.top +UVM_TESTNAME=reset_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov1

run_lsb_00_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file2.wlf -l test2.log  -sv_seed random  work.top +UVM_TESTNAME=lsb_00_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov2 

run_lsb_01_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file3.wlf -l test3.log  -sv_seed random  work.top +UVM_TESTNAME=lsb_01_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov3

run_lsb_10_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file4.wlf -l test4.log  -sv_seed random  work.top +UVM_TESTNAME=lsb_10_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov4


run_lsb_11_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file5.wlf -l test5.log  -sv_seed random  work.top +UVM_TESTNAME=lsb_11_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov5

run_msb_00_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file6.wlf -l test6.log  -sv_seed random  work.top +UVM_TESTNAME=msb_00_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov6

run_msb_01_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file7.wlf -l test7.log  -sv_seed random  work.top +UVM_TESTNAME=msb_01_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov7

run_msb_10_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file8.wlf -l test8.log  -sv_seed random  work.top +UVM_TESTNAME=msb_10_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov8

run_msb_11_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file9.wlf -l test9.log  -sv_seed random  work.top +UVM_TESTNAME=msb_11_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov9

run_lp_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file10.wlf -l test10.log  -sv_seed random  work.top +UVM_TESTNAME=low_pw_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov10

run_cb_test_Questa: sv_cmp
	vsim -cvgperinstance $(VSIMOPT) $(VSIMCOV) $(VSIMBATCH1)  -wlf wave_file11.wlf -l test11.log  -sv_seed random  work.top +UVM_TESTNAME=combine_test +auto+findloop
	vcover report  -cvg  -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov11



view_reset_Questa:
	vsim -view wave_file1.wlf
	
view_lsb_00_Questa:
	vsim -view wave_file2.wlf
	
view_lsb_01_Questa:
	vsim -view wave_file3.wlf
	
view_lsb_10_Questa:
	vsim -view wave_file4.wlf

view_lsb_11_Questa:
	vsim -view wave_file5.wlf

view_msb_00_Questa:
	vsim -view wave_file6.wlf

view_msb_01_Questa:
	vsim -view wave_file7.wlf

view_msb_10_Questa:
	vsim -view wave_file8.wlf

view_msb_11_Questa:
	vsim -view wave_file9.wlf

view_lp_Questa:
	vsim -view wave_file10.wlf

view_cb_Questa:
	vsim -view wave_file11.wlf

report_Questa:
	vcover merge mem_cov mem_cov1 mem_cov2 mem_cov3 mem_cov4 mem_cov5 mem_cov6 mem_cov7 mem_cov8 mem_cov9 mem_cov10 mem_cov11
	vcover report -cvg -details -nocompactcrossbins -codeAll -assert -directive -html mem_cov

regress_Questa: clean_Questa run_base_test_Questa run_reset_test_Questa run_lsb_00_test_Questa run_lsb_01_test_Questa run_lsb_10_test_Questa run_lsb_11_test_Questa run_msb_00_test_Questa run_msb_01_test_Questa run_msb_10_test_Questa run_msb_11_test_Questa report_Questa run_lp_test_Questa cov_Questa

cov_Questa:
	firefox covhtmlreport/index.html&
	
clean_Questa:
	rm -rf transcript* *log* fcover* covhtml* mem_cov* *.wlf modelsim.ini work
	clear
















#---------------------------------------------------------------------------------------------------------------------#


	                 	#----------------------VCS--------------------#


#---------------------------------------------------------------------------------------------------------------------#


sv_cmp_VCS:
	vcs -l vcs.log -timescale=1ns/1ps -sverilog -ntb_opts uvm -debug_access+all -full64 -kdb  -lca -P $(FSDB_PATH)/novas.tab $(FSDB_PATH)/pli.a $(RTL) $(INC) $(SVTB2) $(SVTB1)

run_base_test_VCS:clean sv_cmp_VCS
	./simv -a vcs.log +fsdbfile+wave.fsdb -cm_dir ./mem_cov +ntb_random_seed_automatic +UVM_TESTNAME=apb_spi_vtest_base
	urg -dir mem_cov.vdb -format both -report urgReport
	
run_reset_test_VCS:clean sv_cmp_VCS
	./simv -ucli -a vcs.log +fsdbfile+wave1.fsdb -cm_dir ./mem_cov1 +vcs+loopdetect +vcs+loopreport +ntb_random_seed_automatic +UVM_TESTNAME=reset_test 
	urg -dir mem_cov1.vdb -format both -report urgReport1

run_lsb_00_test_VCS:clean sv_cmp_VCS 
	./simv -a vcs.log +fsdbfile+wave2.fsdb -cm_dir ./mem_cov2 +ntb_random_seed_automatic +UVM_TESTNAME=lsb_00_test 
	urg -dir mem_cov2.vdb -format both -report urgReport2
	
run_lsb_01_test_VCS:clean sv_cmp_VCS 	
	./simv -a vcs.log +fsdbfile+wave3.fsdb -cm_dir ./mem_cov3 +ntb_random_seed_automatic +UVM_TESTNAME=lsb_01_test 
	urg -dir mem_cov3.vdb -format both -report urgReport3

run_lsb_10_test_VCS:clean sv_cmp_VCS 	
	./simv -a vcs.log +fsdbfile+wave4.fsdb -cm_dir ./mem_cov4 +ntb_random_seed_automatic +UVM_TESTNAME=lsb_10_test 
	urg -dir mem_cov4.vdb -format both -report urgReport4

run_lsb_11_test_VCS:clean sv_cmp_VCS 	
	./simv -a vcs.log +fsdbfile+wave5.fsdb -cm_dir ./mem_cov5 +ntb_random_seed_automatic +UVM_TESTNAME=lsb_11_test 
	urg -dir mem_cov5.vdb -format both -report urgReport5


run_msb_00_test_VCS:clean sv_cmp_VCS 	
	./simv -a vcs.log +fsdbfile+wave6.fsdb -cm_dir ./mem_cov6 +ntb_random_seed_automatic +UVM_TESTNAME=msb_00_test 
	urg -dir mem_cov6.vdb -format both -report urgReport6

run_msb_01_test_VCS:clean sv_cmp_VCS 	
	./simv -a vcs.log +fsdbfile+wave7.fsdb -cm_dir ./mem_cov7 +ntb_random_seed_automatic +UVM_TESTNAME=msb_01_test 
	urg -dir mem_cov7.vdb -format both -report urgReport7

run_msb_10_test_VCS:clean sv_cmp_VCS 	
	./simv -a vcs.log +fsdbfile+wave8.fsdb -cm_dir ./mem_cov8 +ntb_random_seed_automatic +UVM_TESTNAME=msb_10_test 
	urg -dir mem_cov8.vdb -format both -report urgReport8

run_msb_11_test_VCS:clean sv_cmp_VCS 	
	./simv -a vcs.log +fsdbfile+wave9.fsdb -cm_dir ./mem_cov9 +ntb_random_seed_automatic +UVM_TESTNAME=msb_11_test 
	urg -dir mem_cov9.vdb -format both -report urgReport9

run_lp_test_VCS:clean sv_cmp_VCS 	
	./simv -a vcs.log +fsdbfile+wave10.fsdb -cm_dir ./mem_cov10 +ntb_random_seed_automatic +UVM_TESTNAME=low_pw_test 
	urg -dir mem_cov10.vdb -format both -report urgReport10

run_cb_test_VCS:clean sv_cmp_VCS 	
	./simv -a vcs.log +fsdbfile+wave11.fsdb -cm_dir ./mem_cov11 +ntb_random_seed_automatic +UVM_TESTNAME=combine_test 
	urg -dir mem_cov11.vdb -format both -report urgReport11



view_reset_VCS: 
	verdi -ssf wave1.fsdb
	
view_lsb_00_VCS: 
	verdi -ssf wave2.fsdb

view_lsb_01_VCS: 
	verdi -ssf wave3.fsdb

view_lsb_10_VCS: 
	verdi -ssf wave4.fsdb

view_lsb_11_VCS: 
	verdi -ssf wave5.fsdb

view_msb_00_VCS: 
	verdi -ssf wave6.fsdb

view_msb_01_VCS: 
	verdi -ssf wave7.fsdb	

view_msb_10_VCS: 
	verdi -ssf wave8.fsdb	

view_msb_11_VCS: 
	verdi -ssf wave9.fsdb	

view_lp_VCS: 
	verdi -ssf wave10.fsdb	

view_cb_VCS: 
	verdi -ssf wave11.fsdb	



report_VCS:
	urg -dir mem_cov1.vdb mem_cov2.vdb mem_cov3.vdb mem_cov4.vdb mem_cov5.vdb mem_cov6.vdb mem_cov7.vdb mem_cov8.vdb mem_cov9.vdb mem_cov10.vdb mem_cov11.vdb -dbname merged_dir/merged_test -format both -report urgReport

regress_VCS: clean_VCS sv_cmp_VCS run_base_test_VCS run_reset_test_VCS run_lsb_00_test_VCS run_lsb_01_test_VCS run_lsb_10_test run_lsb_11_test_VCS msb_00_test_VCS msb_01_test_VCS msb_10_test_VCS msb_11_test_VCS run_lp_test_VCS report_VCS

cov_VCS:
	verdi -cov -covdir merged_dir.vdb

clean_VCS:
	rm -rf simv* csrc* *.tmp *.vpd *.vdb *.key *.log *hdrs.h urgReport* *.fsdb novas* verdi*
	clear

	      

