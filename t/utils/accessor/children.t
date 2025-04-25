
use v5.14;
use warnings;

use require::relative q (test-helper.pl);

arrange_document { <<'END_OF_DOCUMENT' };
package Foo {
}
END_OF_DOCUMENT

assume_accessor q (should return all children of Statement::Package)
	=> where    => where { it_is_statement_package }
	=> accessor => sub { children }
	=> expect   => expect_nodeset (
		expect_element (PPI::Token::Word::       => q (package)),
		expect_element (PPI::Token::Whitespace:: => q ( )),
		expect_element (PPI::Token::Word::       => q (Foo)),
		expect_element (PPI::Token::Whitespace:: => q ( )),
		expect_element (PPI::Structure::Block::  => ()),
	);

assume_accessor q (should return children using starting index)
	=> where    => where { it_is_statement_package }
	=> accessor => sub { children 1 }
	=> expect   => expect_nodeset (
		expect_element (PPI::Token::Whitespace:: => q ( )),
		expect_element (PPI::Token::Word::       => q (Foo)),
		expect_element (PPI::Token::Whitespace:: => q ( )),
		expect_element (PPI::Structure::Block::  => ()),
	);

assume_accessor q (should return children indexed by numbers)
	=> where    => where { it_is_statement_package }
	=> accessor => sub { children -4, -2 }
	=> expect   => expect_nodeset (
		expect_element (PPI::Token::Whitespace:: => q ( )),
		expect_element (PPI::Token::Word::       => q (Foo)),
		expect_element (PPI::Token::Whitespace:: => q ( )),
	);

assume_accessor q (should return children indexed by elements)
	=> document => q ((1, 2, 3, 4, 5)),
	=> where    => where { it_is_statement_expression }
	=> accessor => sub {
		my $element_two  = ppix_search current, where { content eq q (2) };
		my $element_four = ppix_search current, where { content eq q (4) };

		children current, $element_two, $element_four
	}
	=> expect   => expect_nodeset (
		expect_token_number     (q (2)),
		expect_token_operator   (q (,)),
		expect_token_whitespace (q ( )),
		expect_token_number     (q (3)),
		expect_token_operator   (q (,)),
		expect_token_whitespace (q ( )),
		expect_token_number     (q (4)),
	);

had_no_warnings;
done_testing;

