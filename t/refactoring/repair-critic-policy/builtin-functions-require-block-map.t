
use v5.14;
use warnings;

use require::relative q (test-helper.pl);

testing_repair_perl_critic {
	q (PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::RequireBlockMap)
};

assume_refactoring q (should repair map with simple expression)
	=> document       => q (map $_, 1 .. 3)
	=> expect_result  => q (map { $_ } 1 .. 3)
	;

assume_refactoring q (should repair map little bit complex expression)
	=> document       => q (map $_ && foo ($_), 1 .. 3)
	=> expect_result  => q (map { $_ && foo ($_) } 1 .. 3)
	;

not 1 and
assume_refactoring q (should repair map used as function call)
	=> document       => q (map ($_ => q (x)), 1 .. 3)
	=> expect_result  => q ((map { $_ } => q (x)), 1 .. 3)
	;

had_no_warnings;
done_testing;
