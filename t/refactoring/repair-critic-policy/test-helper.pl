
use v5.14;
use warnings;

use require::relative q (../test-helper.pl);

use Module::Load qw ();

sub testing_repair_perl_critic (&) {
	&testing_refactoring (@_);

	my $refactoring = $_[0]->();

	Module::Load::load $refactoring;
	Module::Load::load $refactoring->critic_policy;
}

1;

