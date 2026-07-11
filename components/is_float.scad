// Determines if a number is floating-point as opposed to an integer
// (Probably should be in a dedicated library)
function is_float(
    x
) = 
    // If the variable is not a number, it cannot be a float
    !is_num(x) ? false :

    let(
        // Determine the integer equivalent of the number
        int_x = (x >= 0) ? floor(x) : ceil(x),
    )
    // The number is a float if it is not equal to its integer equivalent
    x != int_x;
