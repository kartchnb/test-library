use<debug_mode.scad>
use<verify_type.scad>



// Performs a length check of a variable
//
// To use, wrap the function call in an assert
// E.g.:
//      assert(verify_len(variable, [0, 42], "variable"))
//
// passed:  variable - the variable to check (list)
//          range - the allowed range as a list containing the lower and upper bound
//          name - the string name of the variable
//              (optional - used for better error messages)
function verify_len(
    variable, 
    range, 
    name=undef,
) =
    // Abort if not in debug mode
    !debug_mode() ? true :

    assert(is_list(variable) || is_string(variable), str("Invalid variable type for \"variable\" - must be a list or string"))
    assert(verify_type(range, "list", "range"))
    assert(len(range) == 2, str("Invalid \"range\" parameter - must be a 2 item list"))

    let(
        lbound=range[0],
        ignore1 = assert(is_undef(lbound) || lbound >= 0, str("Invalid lower range - must be undef, or non-negative")),
        ubound=range[1],
        ignore2 = assert(is_undef(ubound) || ubound >= 0, str("Invalid upper range - must be undef, or a non-negative number")),
        ignore3 = assert(is_undef(lbound) || is_undef(ubound) || lbound <= ubound, str("Invalid upper range - must be less than or equal to the upper bound")),
        ignore4 = assert(is_undef(lbound) || is_undef(ubound) || ubound >= lbound, str("Invalid upper range - must be greater than or equal to the lower bound")),

        result = 
            (is_undef(lbound) ? true : len(variable) >= lbound) && (is_undef(ubound) ? true : len(variable) <= ubound),
        range_string = 
            !is_undef(lbound) && is_undef(ubound) ? str("greater than or equal to ", lbound) :
            is_undef(lbound) && !is_undef(ubound) ? str("less than or equal to ", ubound) :
            !is_undef(lbound) && !is_undef(ubound) ? str("between ", lbound, " and ", ubound) :
            "", // Won't be used
    )

    name != undef ?
        assert(result, str("Invalid list length of \"", name, "(", variable, ") \" - length must be ", range_string)) true :
        assert(result, str("Invalid list length (", variable, ") \" - length must be ", range_string)) true;



assert(verify_len([], [0, undef]));
assert(verify_len([1, 2, 3], [3, 3]));
assert(verify_len([], [undef, 3]));
