
use v5.14;
use warnings;

use require::relative q (test-helper.pl);

testing_repair_perl_critic {
	q (PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::RequireBlockGrep)
};

assume_refactoring q (should repair simple expression)
	=> document       => q (grep $_, 1 .. 3)
	=> expect_result  => q (grep { $_ }, 1 .. 3)
	;

assume_refactoring q (should repair sort with complex condition)
	=> document       => q (sort { $b cmp $a || $hash{$b} <=> $hash{$a} } keys %hash)
	=> expect_result  => q (reverse sort { $a cmp $b || $hash{$a} <=> $hash{$b} } keys %hash)
	;

had_no_warnings;
done_testing;
