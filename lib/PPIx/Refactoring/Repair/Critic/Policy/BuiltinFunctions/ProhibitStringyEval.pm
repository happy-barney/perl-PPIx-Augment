
use v5.14;
use warnings;

package PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::ProhibitStringyEval {
	use parent qw (PPIx::Refactoring::Repair::Critic::Policy);

	use Perl::Critic::Policy::BuiltinFunctions::ProhibitStringyEval;

	use PPIx::Augment::Utils;

	use namespace::clean;

	use constant critic_policy => Perl::Critic::Policy::BuiltinFunctions::ProhibitStringyEval::;

	sub how_to_refactor {
		invoke {
			local $_ = snext_sibling;

			if (it_is_token_symbol) {
				# TODO ...
				return;
			}

			if (it_is_token_quote) {
				my $document = PPI::Document::->new (\ $_->string);

				if ($document->first_token eq q (require)) {
				::diag q (==> string : ), ref $_;
				::diag q (--> literal: ), $_->string;
			}
		};
	}

	sub refactoring_requires {
		# applied only if there will be something to refactor
		#PPIx::Refactoring::Ensure::Include::->new (
		#	module => q (Module::Load),
		#);
	}

	1;
}
