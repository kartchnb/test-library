// Floating-point numbers may appear equal but not evaluate that way
// This function allows some variance when checking two floats
function compare_floats(
    a, 
    b,
    epsilon = 0.00001,
    min_value = 1e-12,
    max_value = 1e308,
) =
    assert(is_num(a), str("Invalid \"a\" parameter \"", a, "\" (must be a number)"))
    assert(is_num(b), str("Invalid \"b\" parameter \"", b, "\" (must be a number)"))

    // Shortcut to handle infinities
    a == b ? true :
    
    let(
        abs_a = abs(a),
        abs_b = abs(b),
        diff = abs(a - b),
    )

    // When a or b are zero or extremely close to it, relative error is less meaningful
    a == 0 || b == 0 || (abs_a + abs_b < min_value) ? diff < (epsilon * min_value) :

    // Final test
    diff / min((abs_a + abs_b), max_value) < epsilon;
