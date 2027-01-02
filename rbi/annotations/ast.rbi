# typed: true

class AST::Node
  sig { override.params(other: T.anything).returns(T::Boolean) }
  def ==(other); end

  sig { override.params(indent: Integer).returns(String) }
  def to_s(indent = T.unsafe(nil)); end
end
