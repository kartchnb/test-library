use<debug_mode.scad>

// Have to use this file directly to prevent recursion with the dictionary library
use<dictionary library/components/is_dictionary.scad>



// Performs a check of a variable type and raises an assert if it's not correct
//
// To use, wrap the function call in an assert
// E.g.:
//      assert(verify_type(variable, "bool", "variable"))
//
// passed:  variable - the variable to check
//          type - the expected type of the variable (see the list in the code)
//          name - the string name of the variable 
//              (optional - used to provide better error messages)
//          type_fn - a function to check custom variable types
//              (optional - only needed for custom variable types)
function verify_type(
    variable, 
    type, 
    name=undef, 
    type_fn=undef
) =
    // Abort if not in debug mode
    !debug_mode() ? true :
    
    // Sanity checks
    assert(is_string(type) || is_list(type), str("Invalid \"type\" specified for verify_type (", type, ") - must be a string"))
    assert(is_undef(name) || is_string(name), str("Invalid \"name\" specified for verify_type (", name, ") - must be a string"))
    assert(is_undef(type_fn) || is_function(type_fn) || is_list(type_fn), str("Invalid \"type_fn\" specified for verify_type (", type_fn, ") - must be a function"))

    let(
        type_check = _verify_type_1(variable, type, type_fn),
    )

    ! is_undef(name) ?
        assert(type_check, str("Invalid variable type for \"", name, "\" (", variable, ") - must be a ", type)) true :
        assert(type_check, str("Invalid variable type (", variable, " - must be a ", type)) true;



function _verify_type_1(
    variable, 
    type, 
    type_fn=undef,
) =
    type == [] ? false :

    is_list(type) ? 
        let(
            first_type = type[0],
            remaining_types = [ for(i = [1: len(type) - 1]) type[i] ],
            first_type_fn = !is_undef(type_fn) ? type_fn[0] : type_fn,
            remaining_type_fn = !is_undef(type_fn) ? [ for(i = [1: len(type_fn) - 1]) type[i] ] : type_fn,
        )

        _verify_type_2(variable, first_type, type_fn) || _verify_type_1(variable, remaining_types, remaining_type_fn) :

    _verify_type_2(variable, type, type_fn);



function _verify_type_2(
    variable,
    type,
    type_fn=undef,
) =
    assert(is_string(type), str("Invalid \"type\" specified for verify_type (", type, ") - must be a string"))
    assert(is_undef(type_fn) || is_function(type_fn), str("Invalid \"type_fn\" specified for verify_type (", type_fn, ") - must be a function"))

    let(
        fn = function(variable) 
            // Determine the type function from the variable type
            type == "undef" ?      is_undef(variable) :
            type == "bool" ?       is_bool(variable) :
            type == "num" ?        is_num(variable) :
            type == "number" ?     is_num(variable) :
            type == "str" ?        is_string(variable) :
            type == "string" ?     is_string(variable) :
            type == "list" ?       is_list(variable) : 
            type == "function" ?   is_function(variable) :
            type == "dictionary" ? is_dictionary(variable) :
            // Custom variables must have their own type function
            type_fn != undef ? type_fn :
            assert(false, str("Unrecognized variable type \"", type, "\" - a type function must be supplied"))
    )

    // Run the check
    fn(variable);



// I can't test negative conditions, so only running positive tests
assert(verify_type(undef,              "undef",           "undef"));
assert(verify_type(true,               "bool",            "bool"));
assert(verify_type(false,              "bool",            "bool"));
assert(verify_type(42,                 "num",             "num"));
assert(verify_type(42,                 "number",          "number"));
assert(verify_type("string",           "string",          "string"));
assert(verify_type([],                 "list",            "list"));
assert(verify_type([1, 2, 3],          "list",            "list"));
assert(verify_type(function() true,    "function",        "function"));
assert(verify_type([["key", "value"]], "dictionary",      "dictionary"));
assert(verify_type(42,                 ["num", "string"], "num or string"));
assert(verify_type("42",               ["num", "string"], "num or string"));
