use strict;
use warnings;
use utf8;
use Test::More;
use File::Temp;
use lib '.';
use t::Util;
use Text::Diff;

# The "power" outputs (*-1.out) need a working Devel::CodeObserver.
# It is an optional dependency and doesn't work on every perl, so only
# check those outputs when it can actually observe the values.
my @powers = (0);
if (has_working_code_observer()) {
    push @powers, 1;
} else {
    diag "Devel::CodeObserver is not available or doesn't work on this perl; skipping the power assert outputs";
}

for my $file (sort <eg/*.t>) {
    for my $reporter (qw(Spec TAP)) {
        for my $power (@powers) {
            note "$file $reporter";
            local $ENV{KANTAN_REPORTER} = $reporter;
            local $ENV{KANTAN_NOOBSERVER} = $power ? 0 : 1;
            (my $outfile = $file) =~ s/\.t\z/-${reporter}-${power}.out/;
            my $expected = slurp_utf8($outfile);

            my $out = run_test($file);
            $out =~ s/\A\n*//;
            $expected =~ s/\A\n*//;

            ok($out eq $expected, $outfile) or diag(diff(\$out, \$expected));
        }
    }
}

done_testing;

sub has_working_code_observer {
    eval { require Devel::CodeObserver; Devel::CodeObserver->VERSION('0.11'); 1 }
        or return 0;
    my $h = +{ f => 1 };
    my $ok = eval {
        my (undef, $result) = Devel::CodeObserver->new->call(sub { $h->{g} });
        @{ $result->dump_pairs } > 0;
    };
    return $ok ? 1 : 0;
}
