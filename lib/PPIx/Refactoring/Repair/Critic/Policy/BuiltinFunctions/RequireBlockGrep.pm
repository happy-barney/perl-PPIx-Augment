
use v5.14;
use warnings;

package PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::RequireBlockGrep {
	use parent qw (PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::RequireBlock);

	use constant critic_policy => q (Perl::Critic::Policy::BuiltinFunctions::RequireBlockGrep);

	1;
}
