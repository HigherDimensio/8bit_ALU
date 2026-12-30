set ref $::env(PDKPATH)/libs.ref/sky130_fd_sc_hd

read_lef $ref/techlef/sky130_fd_sc_hd__nom.tlef
read_lef $ref/lef/sky130_fd_sc_hd.lef
read_liberty $ref/lib/sky130_fd_sc_hd__tt_025C_1v80.lib

read_verilog alu_netlist.v
link_design alu
read_sdc alu.sdc

report_checks