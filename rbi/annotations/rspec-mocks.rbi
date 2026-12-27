# typed: true

module RSpec::Mocks::ArgumentMatchers
  sig { returns(RSpec::Mocks::ArgumentMatchers::AnyArgsMatcher) }
  def any_args; end

  sig { params(args: T.anything).returns(RSpec::Mocks::ArgumentMatchers::HashIncludingMatcher) }
  def hash_including(*args); end
end

module RSpec::Mocks::ExampleMethods
  sig { params(target: T.anything).returns(RSpec::Mocks::AllowanceTarget) }
  def allow(target); end

  sig { params(klass: T::Module[T.anything]).returns(RSpec::Mocks::AnyInstanceAllowanceTarget) }
  def allow_any_instance_of(klass); end

  sig { params(method_name: T.any(String, Symbol), block: T.nilable(Proc)).returns(RSpec::Mocks::Matchers::Receive) }
  def receive(method_name, &block); end

  sig { params(message_return_value_hash: T::Hash[T.any(String, Symbol), T.anything], _block: T.nilable(Proc)).returns(RSpec::Mocks::Matchers::ReceiveMessages) }
  def receive_messages(message_return_value_hash, &_block); end
end

class RSpec::Mocks::AllowanceTarget
  sig { params(matcher: RSpec::Mocks::Matchers::Matcher, block: T.nilable(Proc)).returns(T.untyped) }
  def to(matcher, &block); end
end

class RSpec::Mocks::AnyInstanceAllowanceTarget
  sig { params(matcher: RSpec::Mocks::Matchers::Matcher, block: T.nilable(Proc)).returns(T.untyped) }
  def to(matcher, &block); end
end

# These are defined dynamically from the public methods of `RSpec::Mocks::MessageExpectation`.
class RSpec::Mocks::Matchers::Receive
  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def and_call_original(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def and_invoke(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def and_raise(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def and_return(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def and_wrap_original(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def and_yield(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def at_least(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def exactly(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def once(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def ordered(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def times(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def twice(*args, **kwargs, &block); end

  sig { params(args: T.anything, kwargs: T.anything, block: T.nilable(Proc)).returns(T.self_type) }
  def with(*args, **kwargs, &block); end
end
