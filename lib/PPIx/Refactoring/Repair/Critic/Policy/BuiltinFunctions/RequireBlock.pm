
use v5.14;
use warnings;

package PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::RequireBlock {
	use parent qw (PPIx::Refactoring::Repair::Critic::Policy);

	use PPIx::Augment::Utils;

	use namespace::autoclean;

	sub how_to_refactor {
		invoke {
			::diag q (Found: ), ref (current), q ( ), content;
			my $expression = snext_sibling;

			::diag q (  => snext_sibling ... ), ref ($expression);

			if (it_is_structure_list $expression) {
				# map (first_expression, ..) => (map { first_expression } ...)

				my @replace = children (parent, current, $expression);
				return;
			}

			# policy selects keyword (eg: C<map>, C<grep>)
			my $comma      = snext_sibling $expression;

			my @replace = children (parent, $expression, $comma);
			my @with   = (
				build_block (
					build_token_whitespace (q ( )),
					$expression,
					build_token_whitespace (q ( )),
				),
				it_is_token_whitespace (next_sibling ($comma))
					? ()
					: build_token_whitespace (q ( ))
					,
			);

			elements_replace \ @replace, \ @with;
		};
	}

	1;
}

__END__

=pod

=encoding utf-8

=head1 NAME

PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::RequireBlock

=head1 DESCRIPTION

Base class for refactorings fixing policies prohibiting expression following selected word,

=head1 SEE ALSO

=over

=item L<PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::RequireBlockGrep

=item L<PPIx::Refactoring::Repair::Critic::Policy::BuiltinFunctions::RequireBlockMap

=back

=head1 AUTHOR

Branislav Zahradník <barney@cpan.org>

=head1 COPYRIGHT AND LICENCE

This module is part of the L<PPIx::Augment> distribution.
It may be modified and/or distributed under the same terms as the distribution itself.

=cut
