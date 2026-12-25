# typed: true

class RuboCop::AST::Node
  sig { returns(T.nilable(String)) }
  def const_name; end

  sig { returns(T.nilable(RuboCop::AST::Node)) }
  def parent; end

  sig { returns(T.nilable(String)) }
  def source; end

  sig { returns(T.nilable(::Parser::Source::Range)) }
  def source_range; end

  sig { params(param0: RuboCop::AST::Node).returns(T.nilable(String)) }
  def str_content(param0 = T.unsafe(nil)); end
end

class RuboCop::AST::BlockNode < ::RuboCop::AST::Node
  sig { returns(T.nilable(RuboCop::AST::Node)) }
  def body; end

  sig { returns(T.any(RuboCop::AST::SendNode, RuboCop::AST::SuperNode, RuboCop::AST::LambdaNode, RuboCop::AST::IndexNode)) }
  def send_node; end
end

class RuboCop::AST::HashNode < ::RuboCop::AST::Node
  sig { returns(T::Array[RuboCop::AST::PairNode]) }
  def pairs; end
end

class RuboCop::AST::ProcessedSource
  sig { returns(T.nilable(RuboCop::AST::Node)) }
  def ast; end

  sig { returns(T::Array[::Parser::Source::Comment]) }
  def comments; end
end

module RuboCop::AST::Descendence
  sig { returns(T::Array[RuboCop::AST::Node]) }
  def child_nodes; end

  sig { returns(T::Array[RuboCop::AST::Node]) }
  def descendants; end
end

module RuboCop::AST::HashElementNode
  sig { returns(RuboCop::AST::Node) }
  def key; end

  sig { returns(RuboCop::AST::Node) }
  def value; end
end

module RuboCop::AST::MethodDispatchNode
  sig { returns(Symbol) }
  def method_name; end

  sig { returns(T.nilable(RuboCop::AST::Node)) }
  def receiver; end
end

module RuboCop::AST::MethodIdentifierPredicates
  sig { params(name: T.any(String, Symbol)).returns(T::Boolean) }
  def method?(name); end
end

module RuboCop::AST::ParameterizedNode::RestArguments
  sig { returns(T::Array[RuboCop::AST::Node]) }
  def arguments; end

  sig { returns(T.nilable(RuboCop::AST::Node)) }
  def first_argument; end

  sig { returns(T.nilable(RuboCop::AST::Node)) }
  def last_argument; end
end
