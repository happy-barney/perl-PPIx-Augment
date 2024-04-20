
use v5.14;
use warnings;

use require::relative q (test-helper.pl);

testing_repair_perl_critic {
	q (PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::ProhibitStringyEval)
};

assume_refactoring q (should repair sort with reverse condition)
	=> document       => <<'END_OF_DOCUMENT'
eval qq <require $class>;
eval "require $class; 1";
eval "CORE::require $class";
my @params = $params eq '-' ? () : eval $params;
my $expected = eval $scalar;
@params = eval $_;
END_OF_DOCUMENT
	=> expect_result  => <<'END_OF_DOCUMENT'
eval qq <require $class>;
eval "require $class; 1";
eval "CORE::require $class";
my @params = $params eq '-' ? () : eval $params;
my $expected = eval $scalar;
@params = eval $_;
END_OF_DOCUMENT
	;

had_no_warnings;
done_testing;
