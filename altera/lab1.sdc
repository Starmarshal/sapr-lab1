create_clock -name C -period 20.000 [get_ports {C}]
derive_clock_uncertainty
set_output_delay -clock C 0 [get_ports {Y[*]}]
