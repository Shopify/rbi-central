# typed: true

module RSpec
  class << self
    sig { params(block: T.nilable(T.proc.params(config: RSpec::Core::Configuration).void)).void }
    def configure(&block); end
  end
end

# `before` and `after` hooks yield an `RSpec::Core::Example`, except `:context` hooks, which yield the example group instance.
class RSpec::Core::Configuration
  sig do
    params(
      scope: T.nilable(T.any(Symbol, T::Hash[Symbol, T.untyped])),
      meta: T.any(Symbol, T::Hash[Symbol, T.untyped]),
      block: T.proc.bind(RSpec::Core::ExampleGroup).params(example: T.untyped).void
    ).void
  end
  def before(scope = nil, *meta, &block); end

  sig do
    params(
      scope: T.nilable(T.any(Symbol, T::Hash[Symbol, T.untyped])),
      meta: T.any(Symbol, T::Hash[Symbol, T.untyped]),
      block: T.proc.bind(RSpec::Core::ExampleGroup).params(example: T.untyped).void
    ).void
  end
  def after(scope = nil, *meta, &block); end

  sig do
    params(
      scope: T.nilable(T.any(Symbol, T::Hash[Symbol, T.untyped])),
      meta: T.any(Symbol, T::Hash[Symbol, T.untyped]),
      block: T.proc.bind(RSpec::Core::ExampleGroup).params(example: RSpec::Core::Example::Procsy).void
    ).void
  end
  def around(scope = nil, *meta, &block); end
end

class RSpec::Core::ExampleGroup
  # @shim: RSpec extends example groups with this through `RSpec.configure`
  extend RSpec::Matchers::DSL

  # @shim: RSpec includes this when it configures the mock framework
  include RSpec::Mocks::ExampleMethods

  # @shim: RSpec includes this last, so its `expect` overrides `RSpec::Mocks::ExampleMethods::ExpectHost#expect`
  include RSpec::Matchers
end

module RSpec::Core::MemoizedHelpers
  sig { returns(RSpec::Expectations::ExpectationTarget) }
  def is_expected; end
end
