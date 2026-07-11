use<debug_mode.scad>
use<verify_len.scad>
use<verify_type.scad>



// Performs a range check of a variable
//
// To use, wrap the function call in an assert
// E.g.:
//      assert(verify_range(variable, [0, 42], "variable"))
//
// passed:  variable - the variable to check
//          range - the allowed range as a list containing the lower and upper bound
//          name - the string name of the variable
//              (optional - used for better error messages)
function verify_range(
    variable, 
    range, 
    name=undef
) =
    // Abort if not in debug mode
    !debug_mode() ? true :

    assert(verify_type(variable, "number", "variable"))
    assert(verify_type(range, "list", "range"))
    assert(verify_len(range, [2, 2], "range"))

    let(
        lbound=range[0],
        ubound=range[1],

        result = 
            (is_undef(lbound) ? true : variable >= lbound) && (is_undef(ubound) ? true : variable <= ubound),
        range_string = 
            !is_undef(lbound) && is_undef(ubound) ? 
                lbound == 0 ? "a positive number" :
                str("greater than or equal to ", lbound) :
            is_undef(lbound) && !is_undef(ubound) ? 
                ubound == 0 ? "a negative number" :
                str("less than or equal to ", ubound) :
            !is_undef(lbound) && !is_undef(ubound) ? str("between ", lbound, " and ", ubound) :
            "", // Won't be used
    )

    name != undef ?
        assert(result, str("Invalid value for \"", name, "(", variable, ") \" - must be ", range_string)) true :
        assert(result, str("Invalid value (", variable, ") - must be ", range_string)) true;



assert(verify_range(0, [0, 2]));
