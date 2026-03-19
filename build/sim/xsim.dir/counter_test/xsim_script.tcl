set_param project.enableReportConfiguration 0
load_feature core
current_fileset
xsim {counter_test} -autoloadwcfg -tclbatch {/student/wkokosinski/code/UEC1_VGA/sim/counter/commands.tcl}
