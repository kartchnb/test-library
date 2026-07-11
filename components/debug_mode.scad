// OpenSCAD is considered to be in debugging mode if
// $debug is set to true and geometry is being previewed
function debug_mode() = !is_undef($debug) && $debug && $preview;



// Echo a message only if in debug mode
function debug_echo(
    message,
) = 
    debug_mode() ? echo(message) true : true;
    
module debug_echo(
    message,
)
{
    if(debug_mode()) echo(message);
}



// Echo a message only if rendering a preview
function preview_echo(
    message,
) =
    $preview ? echo(message) true : true;

module preview_echo(
    message,
)
{
    if($preview) echo(message);
    children();
}
