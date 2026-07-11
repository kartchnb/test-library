// Run a function multiple times to generate a basic profile
function profile_function(fn, loops=100) =
    let(
        _sink = [
            for(i = [1: loops])
            let(
                _sink = fn()
            )
            if(false)
            undef,
        ],
    )

    echo(str("Profile completed ", loops, " loops (function result = ", fn(), ")"))
    true;
