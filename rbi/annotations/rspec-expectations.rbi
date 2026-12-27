# typed: true

module RSpec::Expectations::ExpectationTarget::InstanceMethods
  sig { params(matcher: T.anything, message: T.nilable(T.any(String, Proc)), block: T.nilable(Proc)).returns(T.untyped) }
  def not_to(matcher = nil, message = nil, &block); end

  sig { params(matcher: T.anything, message: T.nilable(T.any(String, Proc)), block: T.nilable(Proc)).returns(T.untyped) }
  def to(matcher = nil, message = nil, &block); end
end

module RSpec::Matchers
  sig { params(receiver: T.anything, message: T.nilable(T.any(String, Symbol)), block: T.nilable(Proc)).returns(RSpec::Matchers::BuiltIn::Change) }
  def change(receiver = nil, message = nil, &block); end

  sig { params(value: T.anything, block: T.nilable(T.proc.void)).returns(RSpec::Expectations::ExpectationTarget) }
  def expect(value = T.unsafe(nil), &block); end

  sig { params(expected: T.anything).returns(RSpec::Matchers::BuiltIn::Output) }
  def output(expected = nil); end

  sig { params(error: T.anything, message: T.anything, block: T.nilable(Proc)).returns(RSpec::Matchers::BuiltIn::RaiseError) }
  def raise_error(error = T.unsafe(nil), message = nil, &block); end
end

class RSpec::Matchers::BuiltIn::Output
  sig { returns(T.self_type) }
  def to_stderr; end

  sig { returns(T.self_type) }
  def to_stdout; end
end

module RSpec::Matchers::Composable
  sig { params(matcher: T.anything).returns(RSpec::Matchers::BuiltIn::Compound::And) }
  def and(matcher); end
end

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
      options: T::Hash[Symbol, T.anything],
      match_block: T.proc.bind(RSpec::Matchers::DSL::Matcher).params(actual: T.untyped).returns(T.anything)
    ).void
  end
  def match(options = {}, &match_block); end
end
