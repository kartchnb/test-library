use<debug_mode.scad>
use<verify_value.scad>



// Simple module used to verify calculations match expected values
//
// passed:  value - the value to check
//          expected - the expected value
// An assert will be thrown if there is a mismatch
module verify(
    value, 
    expected
)
{
    // Run only if in debug mode
    if(debug_mode())
    {
        assert(verify_value(value, expected), str("\n    Expect: ", expected, "\n    Actual: ", value, "\n"));
    }
}



/* [Test Code] */
use<is_float.scad>
use<compare_floats.scad>

verify(is_float(42), false);
verify(is_float(42.1), true);
verify(is_float(-42), false);
verify(is_float(-42.1), true);
verify(is_float("a"), false);
verify(is_float("abc"), false);
verify(is_float([]), false);
verify(is_float([42.1]), false);
verify(is_float([1, 2, 3]), false);

verify(compare_floats(1.234567, 1.234567), true);
verify(compare_floats(1.234567, 1.23), false);

verify([42], [42]);
verify([1, 2, 3], [1, 2, 3]);
