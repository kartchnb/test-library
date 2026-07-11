use<compare_floats.scad>
use<debug_mode.scad>
use<is_float.scad>



// Compare two items with special handling for floats and lists
function verify_value(
    a,
    b,
) =
    // Abort if not in debug mode
    !debug_mode() ? true :

    // Handle lists
    is_list(a) ?
        // If both items are not lists, they are not equal
        ! is_list(b) ? false :
        // If both lists are not the same length, they are not equal
        len(a) != len(b) ? false :
        // If the lists are empty, they are equal
        a == [] ? true :
        let(
            // Pull the first item from each list
            first_a = a[0],
            remaining_a = [ for(i=[1: len(a) - 1]) a[i] ],
            first_b = b[0],
            remaining_b = [ for(i=[1: len(b) - 1]) b[i] ],
            // Compare the first items
            compare_result = verify_value(first_a, first_b),
        )
        // Abort if the first items were not equal
        compare_result == false ? false :
        // Otherwise, continue comparing
        verify_value(remaining_a, remaining_b) :

    // Handle floats
    is_float(a) ?
        // If both items are not floats, they are not equal
        ! is_float(b) ? false :
        // Compare both floats
        compare_floats(a, b) :

    // Handle everything else as simple comparisons
    let(
        compare_result = a == b,
    )

    compare_result;
