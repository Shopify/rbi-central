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
