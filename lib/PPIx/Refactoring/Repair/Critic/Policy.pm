
use v5.14;
use warnings;

package PPIx::Refactoring::Repair::Critic::Policy {
	use parent q (PPIx::Refactoring);

	use PPIx::Augment::Utils qw (
		current
		ppi_exclude
		ppi_include
		where
	);

	use namespace::clean;

	use Perl::Critic v1.152;

	sub critic_policy;

	sub what_to_refactor {
		my ($self, $document) = @_;

		my $perl_critic = Perl::Critic::Document::->new (-source => $document);
		$perl_critic->process_annotations;

		my $policy = $self->critic_policy->new;
		my @applies_to = $policy->applies_to;

		return where {
			my $current = current;

			return ppi_exclude unless grep { $current->isa ($_) } @applies_to;
			return ppi_exclude unless my $violation = $policy->violates ($current, $perl_critic);
			return ppi_exclude if $perl_critic->line_is_disabled_for_policy ($violation->location->[0], $self->critic_policy);

			return ppi_include;
		};
	}

	1;
}

__END__

=pod

=encoding utf-8

=head1 NAME

PPIx::Refactoring::Repair::Critic::Policy

=head1 DESCRIPTION

Base class for repairing L<Perl::Critic> violations.

This class uses L<Perl::Critic::Policy> methods C<applies_to> and C<violates>
to determine elements which violates given policy.

It recognizes L<no critic> notifications.

L<Current element|PPIx::Augment::Utils/current element> is an instances
of class specified by L<applies_to>.

=head1 METHODS

=head2 critic_policy

Method must be implemented by child.

	use constant critic_policy => Perl::Critic::Policy::...;

=head1 AUTHOR

Branislav Zahradník <barney@cpan.org>

=head1 COPYRIGHT AND LICENCE

This module is part of L<PPIx::Augment> distribution.

=cut
