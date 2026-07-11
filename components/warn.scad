use<debug_mode.scad>



function warn(
    check, 
    message
) =
    !check ? echo(str("WARNING: ", message)) : undef;
    