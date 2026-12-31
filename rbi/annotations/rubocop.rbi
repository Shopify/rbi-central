# typed: true

class RuboCop::Cop::Base
  sig do
    params(
      node_or_range: T.any(::Parser::Source::Comment, ::Parser::Source::Range, RuboCop::AST::Node),
      message: T.nilable(String),
      severity: T.nilable(T.any(String, Symbol)),
      block: T.nilable(T.proc.params(corrector: RuboCop::Cop::Corrector).void)
    ).void
  end
  def add_offense(node_or_range, message: T.unsafe(nil), severity: T.unsafe(nil), &block); end

  sig { returns(RuboCop::AST::ProcessedSource) }
  def processed_source; end
end

module RuboCop::Ext::Comment
  sig { returns(::Parser::Source::Range) }
  def source_range; end
end

module RuboCop::RSpec::ExpectOffense
  sig { params(correction: String, loop: T::Boolean, source: T.nilable(String)).void }
  def expect_correction(correction, loop: T.unsafe(nil), source: T.unsafe(nil)); end

  sig { params(source: String, file: T.nilable(T.any(String, Pathname, File, Tempfile))).void }
  def expect_no_offenses(source, file = T.unsafe(nil)); end

  sig do
    params(
      source: String,
      file: T.nilable(T.any(String, Pathname, File, Tempfile)),
      severity: T.nilable(Symbol),
      chomp: T::Boolean,
      replacements: T.anything
    ).returns(T::Array[RuboCop::Cop::Offense])
  end
  def expect_offense(source, file = T.unsafe(nil), severity: T.unsafe(nil), chomp: T.unsafe(nil), **replacements); end
end
