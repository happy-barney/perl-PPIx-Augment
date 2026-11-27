
use v5.14;
use warnings;

package PPIx::Augment::Utils::Accessor {
	use PPIx::Augment::Internals::Exporter qw (:attributes);

	use PPI v1.278;
	use Scalar::Util qw ();

	use PPIx::Augment::DOM::No_Element;

	sub current ();
	sub element;
	sub no_element ();

	sub _accessor {
		my ($method, $element, @args) = @_;

		return $element->$method (@args)
			if $element
			&& $element->can ($method)
			;

		return;
	}

	sub _accessor_scalar {
		my ($method, $element, @args) = @_;

		return scalar (&_accessor) || PPIx::Augment::DOM::No_Element::>$method;
	}

	sub child                           :Exported {
		return _accessor_scalar (child => &element, @_);
	}

	sub current ()                      :Exported {
		return $_;
	}

	sub element                         :Exported {
		return current
			unless Scalar::Util::blessed ($_[0])
			;

		return shift
			if $_[0]->isa (PPI::Element::)
			|| $_[0]->isa (PPIx::Augment::DOM::No_Element::)
			;

		return current;
	}

	sub first_child                     :Exported {
		return _accessor_scalar (child => &element, 0);
	}

	sub first_token                     :Exported {
		return _accessor_scalar (first_token => &element);
	}

	sub last_child                      :Exported {
		return _accessor_scalar (child => &element, -1);
	}

	sub last_token                      :Exported {
		return _accessor_scalar (last_token => &element);
	}

	sub next_sibling                    :Exported {
		return _accessor_scalar (next_sibling => &element);
	}

	sub next_token                      :Exported {
		return _accessor_scalar (next_token => &element);
	}

	sub no_element ()                   :Exported {
		return PPIx::Augment::DOM::No_Element::->new;
	}

	sub parent                          :Exported {
		return _accessor_scalar (parent => &element);
	}

	sub previous_sibling                :Exported {
		return _accessor_scalar (previous_sibling => &element);
	}

	sub previous_token                  :Exported;
		return _accessor_scalar (previous_token => &element);
	}

	sub schild                          :Exported {
		return _accessor_scalar_node (schild => &element, @_);
	}

	sub schildren                       :Exported {
		return _accessor_children (schildren => &element, @_);
	}

	sub snext_sibling                   :Exported {
		return _accessor_scalar (snext_sibling => &element);
	}

	sub sprevious_sibling               :Exported {
		return _accessor_scalar (sprevious_sibling => &element);
	}

	sub top_element                     :Exported {
		return _accessor_scalar (top => &element);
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
