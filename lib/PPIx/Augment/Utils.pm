
use v5.14;
use warnings;

package PPIx::Augment::Utils {
	use PPIx::Augment::Internals::Exporter qw (reexport);

	reexport { tag => q (accessor)       } q (PPIx::Augment::Utils::Accessor);
	reexport { tag => q (builder)        } q (PPIx::Augment::Utils::Builder);
	reexport { tag => q (classification) } q (PPIx::Augment::Utils::Classification);
	reexport { tag => q (transformation) } q (PPIx::Augment::Utils::Transformation);
	reexport { tag => q (traversal)      } q (PPIx::Augment::Utils::Traversal);

	1;
}

__END__

=pod

=encoding utf-8

=head1 NAME

PPIx::Augment::Utils - PPI processing utils

=head1 DESCRIPTION

Inspired by L<PPIx::Utils>, this module provides functions to make working
with L<PPI> easier (to write and read).
It provides similar functions for things L<PPIx::Augment> introduces.

Unless specified otherwise, every function is exported by default.

Exportable tags:

=over

=item C<:all>

Exports all exportable functions

=item C<:accessor>

Exports all L</ACCESSOR FUNCTIONS>

=item C<:builder>

Exports all L</BUILDER FUNCTIONS>

=item C<:classification>

Exports all L</CLASSIFICATION FUNCTIONS>

=item C<:default>

Exports all functions exported by default

=item C<:transformation>

Exports all L</TRANSFORMATION FUNCTIONS>

=item C<:traversal>

Exports all L</TRAVERSAL FUNCTIONS>

=back

=head1 GLOSSARY

=over

=item current element

An element currently processed by traversal functions, stored in C<$_>.

=item effective element

First argument of the function, if it is an instance of L<PPI::Element> or L</no element>,
L</current element> otherwise.

=item no element

A false value returned by an element accessor when there is no element to be returned.
The value is compatible with L<PPI> (as an empty string).

The value is an instance of a class that:

=over

=item evaluates to false

=item mimics PPI elements by returning safe false values

=back

=back

=head1 ACCESSOR FUNCTIONS

Helper functions to access various data of a L<PPI::Element> instance,
whether they are accessible via a direct method or have to be populated.

All accessor functions recognize C</no element> and return the corresponding value.

Unless specified otherwise, all functions work with L</effective element>.

=head2 current ()

Returns L</current element>.

=head2 element

Returns L</effective element>.

Assumed usage in functions accepting L</effective_element>, leveraging Perl
magic when calling function with C<&> and without arguments.

Returns first argument (and shifts them) if first argument looks like an element,
otherwise uses L</current element>.

    sub my_classification {
        my $effective_element = &element;
        my @arguments = @_;
    }

=head2 no_element ()

Returns value representing meaning "there is no element".
Returned value is blessed object, supporting all L<PPI::Element> and L<PPI::Node>
methods implemented to return reasonable "there is no element".

=head1 BUILDER FUNCTIONS

Helper functions to construct new L<PPI> / L<PPIx::Augment> elements,
usually taking decomposed values and merging them into the corresponding element / node.

=head1 CLASSIFICATION FUNCTIONS

Helper functions to identify an instance of L<PPI::Element>.

Unless specified otherwise, all functions work with L</effective element>.

=head1 TRANSFORMATION FUNCTIONS

Helper functions to modify L</effective element>.

=head1 TRAVERSAL FUNCTIONS

Helper functions to navigate through documents / elements.

=head1 AUTHOR

Branislav Zahradník <barney@cpan.org>

=head1 COPYRIGHT AND LICENCE

This module is part of the L<PPIx::Augment> distribution.
It may be modified and/or distributed under the same terms as the distribution itself.

=cut
