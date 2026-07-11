$debug = true;

include<../components/debug_mode.scad>
include<../components/compare_floats.scad>
include<../components/is_float.scad>
include<../components/profile.scad>
include<../components/verify_len.scad>
include<../components/verify_range.scad>
include<../components/verify_type.scad>
include<../components/verify_value.scad>
include<../components/verify.scad>

debug_echo("All tests pass");
