
use v5.14;
use warnings;

package PPIx::Augment::Structure::Method::Call {
	use parent qw (PPI::Token::Operator);

	use Safe::Isa qw ($_isa);

	use mro q (c3);

	sub invocant {
		die q (not implemented yet);
	}

	sub element_method {
		my ($self) = @_;

		return $self->snext_sibling;
	}

	sub method_name {
		my ($self) = @_;

		my $element = $self->element_method;

		return $element->content
			if $element->isa (q (PPI::Token::Word))
			;

		return q ();
	}

	sub arguments {
		my ($self) = @_;

		my $list = $self->element_method->snext_sibling;

		return
			unless $list->$_isa (q (PPI::Structure::List))
			;

		my $expression = $list->first_element;
		$expression = $expression->snext_sibling
			unless $expression->significant
			;

		return $expression->children;
	}

	1;
};

__END__

=pod

=encoding utf-8

=head1 NAME

PPIx::Augment::Structure::Constructor - Augmented PPI class

=head1 INHERITANCE

=head1 DESCRIPTION

Augmented counterpart to L<PPI::Structure::Constructor>.

=head1 METHODS

=head1 AUTHOR

Branislav Zahradník <barney@cpan.org>

=head1 COPYRIGHT AND LICENCE

This module is part of L<PPIx::Augment> distribution.

=cut

