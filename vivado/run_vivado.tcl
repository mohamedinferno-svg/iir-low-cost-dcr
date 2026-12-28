# Synthesis + place & route of the IIR filters, out of context (no pins, no board needed).
#
#   vivado -mode batch -source run_vivado.tcl -tclargs LOTS PART SHARD NSHARDS
#
#   LOTS     0 = two-run trial, 1, 2, 3, or a list such as 1,2   (default 0)
#   PART     default xc7a35tcpg236-1
#   SHARD NSHARDS   to split the work between several Vivado processes (default 0 1)
#
# The runs are listed in plan.csv. Each run writes results/<run>.csv and reports/<run>_*.rpt.
# A finished run is never repeated: restarting the same command resumes the work.
# results_vivado.csv is rebuilt from results/*.csv at the end of every call.

proc argdef {i def} { global argv; if {[llength $argv] > $i} { return [lindex $argv $i] }; return $def }
set lots    [split [argdef 0 0] ,]
set part    [argdef 1 xc7a35tcpg236-1]
set shard   [argdef 2 0]
set nshards [argdef 3 1]
set here    [file dirname [file normalize [info script]]]
foreach d {results reports work failures} { file mkdir [file join $here $d] }

if {[llength [get_parts -quiet $part]] == 0} {
  puts "ERROR_PART: $part is not installed. Installed Artix-7 parts:"
  puts [get_parts -quiet xc7a*]
  exit 2
}
set header "run,circuit,style,dsp_allowed,period_ns,lot,part,vivado,LUT,FF,DSP,CARRY4,WNS_ns,Fmax_MHz,P_total_W,P_dynamic_W,P_static_W,activity"

proc grab {txt re} { if {[regexp $re $txt -> v]} { return $v }; return NA }
proc save {path txt} { set f [open $path w]; puts $f $txt; close $f }

proc one_run {run circuit style dsp period lot} {
  global here part header
  set xdc [file join $here work $run.xdc]
  save $xdc "create_clock -name clk -period $period \[get_ports clk\]"
  create_project -in_memory -part $part
  read_verilog [file join $here verilog $style $circuit.v]
  read_xdc $xdc
  synth_design -top filtre -part $part -mode out_of_context -max_dsp [expr {$dsp ? -1 : 0}]
  opt_design
  place_design
  route_design

  set u [report_utilization -return_string]
  set t [report_timing_summary -return_string]
  save [file join $here reports ${run}_utilization.rpt] $u
  save [file join $here reports ${run}_timing.rpt] $t
  save [file join $here reports ${run}_route.rpt] [report_route_status -return_string]

  # Same declared activity for every filter: reset inactive, random input bits.
  set act declared
  if {[catch {
    set_switching_activity -toggle_rate 0 -static_probability 0 [get_ports rst]
    set_switching_activity -toggle_rate 50 -static_probability 0.5 [get_ports {x[*]}]
  } e]} { set act default; puts "WARNING_ACTIVITY $run: $e" }
  set p [report_power -return_string]
  save [file join $here reports ${run}_power.rpt] $p

  set lut [grab $u {Slice LUTs\*?\s*\|\s*(\d+)}]
  set ff  [grab $u {Slice Registers\s*\|\s*(\d+)}]
  set nd  [grab $u {DSPs\s*\|\s*(\d+)}]
  set car [llength [get_cells -quiet -hierarchical -filter {REF_NAME == CARRY4}]]
  set wns NA; set fmax NA
  set tp [get_timing_paths -quiet -setup -max_paths 1 -from [get_clocks clk] -to [get_clocks clk]]
  if {[llength $tp]} {
    set s [get_property SLACK $tp]
    if {[string is double -strict $s]} { set wns $s; set fmax [format %.2f [expr {1000.0 / ($period - $s)}]] }
  }
  set pt [grab $p {Total On-Chip Power \(W\)\s*\|\s*(<?[\d.]+)}]
  set pd [grab $p {Dynamic \(W\)\s*\|\s*(<?[\d.]+)}]
  set ps [grab $p {Device Static \(W\)\s*\|\s*(<?[\d.]+)}]
  set out [file join $here results $run.csv]
  save $out.tmp "$header\n$run,$circuit,$style,$dsp,$period,$lot,$part,[version -short],$lut,$ff,$nd,$car,$wns,$fmax,$pt,$pd,$ps,$act"
  file rename -force $out.tmp $out
}

set f [open [file join $here plan.csv] r]; set lines [split [string trim [read $f]] "\n"]; close $f
set k -1; set done 0; set bad 0
foreach l [lrange $lines 1 end] {
  lassign [split [string trim $l] ,] run circuit style dsp period lot trial
  if {[lsearch -exact $lots 0] >= 0 && $trial == 1} { set take 1 } else { set take [expr {[lsearch -exact $lots $lot] >= 0}] }
  if {!$take} continue
  incr k
  if {$k % $nshards != $shard} continue
  if {[file exists [file join $here results $run.csv]]} continue
  puts "RUN_START $run"
  set t0 [clock seconds]
  if {[catch { one_run $run $circuit $style $dsp $period $lot } err]} {
    incr bad; puts "RUN_FAILED $run: $err"
    save [file join $here failures $run.txt] $err
  } else {
    incr done; file delete [file join $here failures $run.txt]
    puts "RUN_OK $run [expr {[clock seconds] - $t0}] s"
  }
  catch {close_project}
}

set all [lsort [glob -nocomplain -directory [file join $here results] *.csv]]
set f [open [file join $here results_vivado.csv] w]; puts $f $header
foreach r $all { set g [open $r r]; puts $f [lindex [split [read $g] "\n"] 1]; close $g }
close $f
puts "SUMMARY new_ok=$done failed=$bad total_results=[llength $all]"
