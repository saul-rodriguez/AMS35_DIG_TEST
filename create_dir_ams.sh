export AMS_DIR=/opt/pdk/ams/410
export PROJ_DIR=my_counter

#io cells 
export LIBERTY=$AMS_DIR/liberty/c35_3.3V
# Needed:
# c35_CORELIB_TYP.lib
# c35_CORELIB_WC.lib
# c35_CORELIB_BC.lib

# c35_IOLIB_TYP.lib
# c35_IOLIB_WC.lib
# c35_IOLIB_BC.lib

export VERILOG_CELLS=$AMS_DIR/verilog/c35b4/c35_CORELIBD.v
export VERILOG_IO=$AMS_DIR/verilog/c35b4/c35_IOLIB.v
export VERILOG_PRIMITIVES=$AMS_DIR/verilog/udp.v

# Needed:
# c35_CORELIBD.v   Corelib dense
# ../udp.v	   digital primitives
# c35_IOLIB.v	   IO 3V

#QRC-tech files
export QRCTECH=$AMS_DIR/assura/c35b4/c35b4c3

#Captables
export CAPTABLE=$AMS_DIR/cds/HK_C35/LEF/encounter

mkdir $PROJ_DIR
cd $PROJ_DIR

mkdir virtuoso
mkdir src
mkdir genus
mkdir liberty
mkdir innovus
mkdir sim_rtl
mkdir sim_gate
mkdir sim_postlay

ln -s $QRCTECH innovus/QRCTECH
ln -s $CAPTABLE innovus/CAPTABLE 

ln -s $LIBERTY liberty/LIBERTY

cd src	
ln -s $VERILOG_CELLS .
ln -s $VERILOG_IO .
ln -s $VERILOG_PRIMITIVES .

cd ..
cd ..






