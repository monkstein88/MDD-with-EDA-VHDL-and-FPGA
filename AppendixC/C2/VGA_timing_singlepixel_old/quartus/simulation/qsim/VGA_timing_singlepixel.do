onerror {exit -code 1}
vlib work
vcom -work work VGA_timing_singlepixel.vho
vcom -work work Waveform.vwf.vht
vsim -novopt -c -t 1ps -L cyclonev -L altera -L altera_mf -L 220model -L sgate -L altera_lnsim work.VGA_timing_singlepixel_vhd_vec_tst
vcd file -direction VGA_timing_singlepixel.msim.vcd
vcd add -internal VGA_timing_singlepixel_vhd_vec_tst/*
vcd add -internal VGA_timing_singlepixel_vhd_vec_tst/i1/*
proc simTimestamp {} {
    echo "Simulation time: $::now ps"
    if { [string equal running [runStatus]] } {
        after 2500 simTimestamp
    }
}
after 2500 simTimestamp
run -all
quit -f



