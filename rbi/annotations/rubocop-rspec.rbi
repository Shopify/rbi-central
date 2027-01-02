# typed: true

module RuboCop::RSpec::Language
  sig { params(param0: RuboCop::AST::Node).returns(T.nilable(T::Boolean)) }
  def let?(param0 = T.unsafe(nil)); end

  sig { params(param0: RuboCop::AST::Node).returns(T.nilable(T::Boolean)) }
  def subject?(param0 = T.unsafe(nil)); end
end
