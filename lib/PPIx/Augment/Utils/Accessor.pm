
use v5.14;
use warnings;

package PPIx::Augment::Utils::Accessor {
	use PPIx::Augment::Internals::Exporter qw (:attributes);

	use PPI v1.278;

	sub current ();

	sub current ()                      :Exported {
		return $_;
	}

	1;
}

__END__

=pod

=encoding utf-8

=head1 NAME

PPIx::Augment::Utils::Accessor - PPI processing utils

=head1 AUTHOR

Branislav Zahradník <barney@cpan.org>

=head1 COPYRIGHT AND LICENCE

This module is part of the L<PPIx::Augment> distribution.
It may be modified and/or distributed under the same terms as the distribution itself.

=cut
