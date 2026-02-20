create_route_type -name LeafUnshield -bottom_preferred_layer 2 -top_preferred_layer 3 
set_ccopt_property -route_type LeafUnshield -net_type leaf 

create_route_type -name TrunkUnshield -bottom_preferred_layer 2 -top_preferred_layer 3 
set_ccopt_property -route_type TrunkUnshield -net_type trunk 

timeDesign -preCTS 
timeDesign -preCTS -hold 

delete_ccopt_clock_tree_spec
create_ccopt_clock_tree_spec -file "output/ccopt.spec"

source "output/ccopt.spec" 

set_ccopt_property allow_resize_of_dont_touch_cells false

# bulk based cells c35
set_ccopt_mode -cts_inverter_cells {INVX1 INVX2 INVX3 INVX4 INVX6 INVX8 INVX12 INVX16 INVX24 INVX32}
set_ccopt_mode -cts_buffer_cells {BUFX2 BUFX3 BUFX4 BUFX6 BUFX8 BUFX12 BUFX16 BUFX24 BUFX32} 

#ccopt_design -cts 
# 
clock_opt_design -cts

setRouteMode -earlyGlobalMaxRouteLayer 4
optDesign -postCTS
optDesign -postCTS -hold

