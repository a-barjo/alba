use std::collections::HashMap;
use std::fmt;

/// Error types for the parser
#[derive(Debug)]
pub enum ParseError {
	UnexpectedToken,
	UnclosedBrace,
	InvalidSyntax(String),
}

pub struct Token<'a> {
	kind: TokenKind,
	text: &'a str,
}

impl Token<'_> {
	pub fn is_keyword(&self) -> bool {
		match self.kind {
			TokenKind::Let | TokenKind::Fn | TokenKind::Return => true,
			_ => false,
		}
	}
}

pub fn parse(source: &str) -> Result<Vec<Token>, ParseError> {
	let mut tokens = Vec::new();
	for line in source.lines() {
		if !line.is_empty() {
			tokens.push(Token { kind: TokenKind::Text, text: line });
		}
	}
	Ok(tokens)
}

fn print_tokens(tokens: &[Token]) {
	for t in tokens {
		println!("{:?}", t);
	}
}
