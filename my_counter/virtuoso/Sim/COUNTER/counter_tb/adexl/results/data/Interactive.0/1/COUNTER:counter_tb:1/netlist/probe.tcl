
# This is the NC-SIM(R) probe command file
# used in the AMS-ADE integration.


#
# Database settings
#
if { [info exists ::env(AMS_RESULTS_DIR) ] } { set AMS_RESULTS_DIR $env(AMS_RESULTS_DIR)} else {set AMS_RESULTS_DIR "../psf"}
database -open ams_database -into ${AMS_RESULTS_DIR} -default

#
# Probe settings
#
probe -create -emptyok -database ams_database {counter_tb.enable}
probe -create -emptyok -database ams_database {counter_tb.clk}
probe -create -emptyok -database ams_database {counter_tb.reset}
probe -create -emptyok -database ams_database {counter_tb.out[7]}
probe -create -emptyok -database ams_database {counter_tb.out[6]}
probe -create -emptyok -database ams_database {counter_tb.out[5]}
probe -create -emptyok -database ams_database {counter_tb.out[4]}
probe -create -emptyok -database ams_database {counter_tb.out[3]}
probe -create -emptyok -database ams_database {counter_tb.out[2]}
probe -create -emptyok -database ams_database {counter_tb.out[1]}
probe -create -emptyok -database ams_database {counter_tb.out[0]}

