#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Thu Feb 19 10:37:01 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v23.15-s106_1 (64bit) 07/16/2025 17:15 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 23.15-s106_1 NR250707-2219/23_15-UB (database version 18.20.674) {superthreading v2.20}
#@(#)CDS: AAE 23.15-s032 (64bit) 07/16/2025 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 23.15-s037_1 () Jul 16 2025 02:46:10 ( )
#@(#)CDS: SYNTECH 23.15-s011_1 () Jun 23 2025 00:02:58 ( )
#@(#)CDS: CPE v23.15-s089
#@(#)CDS: IQuantus/TQuantus 23.1.1-s476 (64bit) Wed Jul 2 23:22:08 PDT 2025 (Linux 3.10.0-693.el7.x86_64)

set_global _enable_mmmc_by_default_flow      $CTE::mmmc_default
suppressMessage ENCEXT-2799
win
setOaxMode -compressLevel 0
setOaxMode -allowBitConnection true
setOaxMode -allowTechUpdate false
setOaxMode -updateMode true
setDesignMode -process 250
setViaGenMode -symmetrical_via_only true
set_table_style -no_frame_fix_width
set_global timing_report_enable_auto_column_width true
setMultiCpuUsage -localCpu 4
set init_gnd_net gnd!
set init_verilog ../src/counter.v
set init_mmmc_file AMS_C35.view
set init_top_cell counter
set init_oa_ref_lib {TECH_C35B4 CORELIBD COUNTER}
set init_pwr_net vdd!
init_design
set init_gnd_net gnd!
set init_verilog ../src/counter.v
set init_mmmc_file AMS_C35.view
set init_top_cell counter
set init_oa_ref_lib {TECH_C35B4 CORELIBD COUNTER}
set init_pwr_net vdd!
init_design
