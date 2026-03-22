
use v5.14;
use warnings;

package PPIx::Augment::Utils::Accessor {
	use PPIx::Augment::Internals::Exporter qw (:attributes);

	use PPI v1.278;
	use Scalar::Util qw ();

	sub current ();
	sub element;

	sub current ()                      :Exported {
		return $_;
	}

	sub element                         :Exported {
		return current
			unless Scalar::Util::blessed ($_[0])
			;

		return shift
			if $_[0]->isa (PPI::Element::)
			;


		return current;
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
