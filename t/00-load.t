use strict;
use warnings;
use Test::More;

# The 1.00 release installed no module file, so this is the test that would have caught it.
use_ok('CheerLights::API', qw(
    get_current_color get_current_hex get_current_color_name get_color_history
    color_name_to_hex hex_to_rgb is_valid_color
));

ok(defined $CheerLights::API::VERSION, 'the module has a version');
like($INC{'CheerLights/API.pm'}, qr{CheerLights[/\\]API\.pm$}, 'loaded from an installed path');

done_testing;
