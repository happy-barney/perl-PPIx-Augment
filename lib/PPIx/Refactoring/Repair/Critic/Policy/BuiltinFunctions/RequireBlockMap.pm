
use v5.14;
use warnings;

package PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::RequireBlockMap {
	use parent qw (PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::RequireBlock);

	use constant critic_policy => q (Perl::Critic::Policy::BuiltinFunctions::RequireBlockMap);

	1;
}
