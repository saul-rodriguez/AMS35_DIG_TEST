#only logical letlist
saveNetlist "output/pnr.v" 

#physical instances including power and ground (for LVS in calibre)
saveNetlist "output/pnr_lvs.v" -phys -excludeLeafCell

#logical netlist + capacitors (for LVS in Cadence)

#bulk based cells x035
saveNetlist "output/pnr_cap.v"  -includePhysicalCell { FILLCAPX32 FILLCAPX16 FILLCAPX8 FILLCAPX4 FILLCAPX2 }


