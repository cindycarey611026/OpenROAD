# gcd flow pipe cleaner
source "helpers.tcl"
source "flow_helpers.tcl"
source "Nangate45/Nangate45.vars"

set design "gcd"
set top_module "gcd"
set synth_verilog "gcd_nangate45.v"
set sdc_file "gcd_nangate45.sdc"
# set die_area {0 0 100.13 100.8}
# set core_area {10.07 11.2 90.25 91}

# Die: outer T (unchanged, 8 vertices)
set die_area {30 0   50 0   50 40   80 40\
             80 60   0 60   0 40   30 40}

# Core: inner T entirely inside the die (8 vertices)
set core_area {34 4  46 4  46 44  76 44\
              76 56  4 56  4 44  34 44}

include -echo "flow.tcl"
