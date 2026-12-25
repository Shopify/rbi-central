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
