# typed: true

module RSpec::Matchers::DSL
  sig do
    params(
      name: T.any(String, Symbol),
      declarations: T.proc.bind(T.class_of(RSpec::Matchers::DSL::Matcher)).params(expected: T.untyped).void
    ).void
  end
  def define(name, &declarations); end

  sig do
    params(
      name: T.any(String, Symbol),
      declarations: T.proc.bind(T.class_of(RSpec::Matchers::DSL::Matcher)).params(expected: T.untyped).void
    ).void
  end
  def matcher(name, &declarations); end
end

module RSpec::Matchers::DSL::Macros
  sig do
    params(
      options: T::Hash[Symbol, T.untyped],
      match_block: T.proc.bind(RSpec::Matchers::DSL::Matcher).params(actual: T.untyped).returns(T.anything)
    ).void
  end
  def match(options = {}, &match_block); end
end
