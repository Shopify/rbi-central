# typed: true

class RuboCop::CLI
  sig { params(args: T::Array[String]).returns(Integer) }
  def run(args = T.unsafe(nil)); end
end

class RuboCop::Config
  sig { params(_arg0: String, _arg1: T.anything, _arg2: T.nilable(Proc)).returns(Object) }
  def dig(*_arg0, **_arg1, &_arg2); end

  sig { params(cop: T.any(String, T.class_of(RuboCop::Cop::Base))).returns(T::Hash[String, Object]) }
  def for_cop(cop); end

  sig { params(cop: T.any(String, T.class_of(RuboCop::Cop::Base))).returns(T::Hash[String, Object]) }
  def for_enabled_cop(cop); end
end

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

  sig { params(processed_source: RuboCop::AST::ProcessedSource, offset: Integer, original: RuboCop::AST::ProcessedSource).void }
  def begin_investigation(processed_source, offset: T.unsafe(nil), original: T.unsafe(nil)); end

  sig { returns(RuboCop::Config) }
  def config; end

  sig { returns(String) }
  def cop_name; end

  sig { params(source: String, path: T.nilable(String)).returns(RuboCop::AST::ProcessedSource) }
  def parse(source, path = T.unsafe(nil)); end

  sig { returns(RuboCop::AST::ProcessedSource) }
  def processed_source; end

  sig { returns(T.nilable(Rubydex::Graph)) }
  def project_index; end

  sig { void }
  def self.exclude_from_registry; end
end

class RuboCop::Cop::Corrector < ::Parser::Source::TreeRewriter
  sig { override.params(node_or_range: T.any(::Parser::Source::Comment, ::Parser::Source::Range, RuboCop::AST::Node), content: String).returns(T.self_type) }
  def insert_after(node_or_range, content); end

  sig { override.params(node_or_range: T.any(::Parser::Source::Comment, ::Parser::Source::Range, RuboCop::AST::Node), content: String).returns(T.self_type) }
  def insert_before(node_or_range, content); end

  sig { override.params(node_or_range: T.any(::Parser::Source::Comment, ::Parser::Source::Range, RuboCop::AST::Node)).returns(T.self_type) }
  def remove(node_or_range); end

  sig { override.params(node_or_range: T.any(::Parser::Source::Comment, ::Parser::Source::Range, RuboCop::AST::Node), content: String).returns(T.self_type) }
  def replace(node_or_range, content); end
end

class RuboCop::Cop::Layout::ClassStructure < ::RuboCop::Cop::Base
  private

  sig { params(node: RuboCop::AST::Node).returns(T::Array[RuboCop::AST::Node]) }
  def movable_span(node); end

  sig { params(node: RuboCop::AST::Node).returns(T::Array[RuboCop::AST::Node]) }
  def moved_group(node); end
end

class RuboCop::Cop::Layout::EmptyLineBetweenDefs < ::RuboCop::Cop::Base
  private

  sig { params(node: T.nilable(RuboCop::AST::Node)).returns(T.nilable(T::Boolean)) }
  def candidate?(node); end
end

class RuboCop::Cop::Metrics::Utils::AbcSizeCalculator
  sig { params(node: RuboCop::AST::Node, discount_repeated_attributes: T::Boolean).returns([Float, String]) }
  def self.calculate(node, discount_repeated_attributes: T.unsafe(nil)); end
end

class RuboCop::Cop::Metrics::Utils::CodeLengthCalculator
  sig { returns(Integer) }
  def calculate; end
end

class RuboCop::Cop::Registry
  sig { returns(T::Array[Symbol]) }
  def departments; end

  sig { returns(T::Array[String]) }
  def names; end

  sig do
    params(
      name: String,
      path: T.nilable(String),
      warn: T::Boolean,
      correct_namespace: T::Boolean
    ).returns(String)
  end
  def qualified_cop_name(name, path, warn: T.unsafe(nil), correct_namespace: T.unsafe(nil)); end

  sig { params(department: Symbol).returns(RuboCop::Cop::Registry) }
  def without_department(department); end

  sig { returns(RuboCop::Cop::Registry) }
  def self.global; end
end

class RuboCop::Cop::Style::BisectedAttrAccessor::Macro
  sig { returns(T::Boolean) }
  def all_bisected?; end
end

class RuboCop::Cop::VariableForce::Variable
  sig { returns(RuboCop::AST::Node) }
  def declaration_node; end
end

class RuboCop::DirectiveComment
  sig { returns(T::Boolean) }
  def start_with_marker?; end
end

module CopHelper
  sig { params(source: String, file: T.nilable(T.any(String, Pathname, File, Tempfile))).returns(String) }
  def autocorrect_source(source, file = T.unsafe(nil)); end

  sig { params(source: String, file: T.nilable(T.any(String, Pathname, File, Tempfile))).returns(T::Array[RuboCop::Cop::Offense]) }
  def inspect_source(source, file = T.unsafe(nil)); end
end

module RuboCop::Cop::CommentsHelp
  sig { params(node: RuboCop::AST::Node).returns(T::Enumerable[::Parser::Source::Comment]) }
  def comments_in_range(node); end

  sig { params(node: RuboCop::AST::Node).returns(::Parser::Source::Range) }
  def source_range_with_comment(node); end
end

module RuboCop::Cop::IgnoredNode
  sig { params(node: RuboCop::AST::Node).void }
  def ignore_node(node); end

  sig { params(node: RuboCop::AST::Node).returns(T::Boolean) }
  def part_of_ignored_node?(node); end

  private

  sig { returns(T::Array[RuboCop::AST::Node]) }
  def ignored_nodes; end
end

module RuboCop::Cop::Metrics::Utils::RepeatedCsendDiscount
  sig { void }
  def reset_repeated_csend; end
end

module RuboCop::Cop::ProjectIndexHelp
  private

  sig { params(const_node: RuboCop::AST::ConstNode).returns(T.nilable(Rubydex::Declaration)) }
  def resolve_constant_in_index(const_node); end

  sig { params(path: String, other: String).returns(T::Boolean) }
  def same_file?(path, other); end
end

module RuboCop::Cop::RangeHelp
  private

  sig { params(range1: ::Parser::Source::Range, range2: ::Parser::Source::Range).returns(::Parser::Source::Range) }
  def add_range(range1, range2); end

  sig { params(start_pos: Integer, end_pos: Integer).returns(::Parser::Source::Range) }
  def range_between(start_pos, end_pos); end

  sig { params(range: ::Parser::Source::Range, include_final_newline: T::Boolean, buffer: ::Parser::Source::Buffer).returns(::Parser::Source::Range) }
  def range_by_whole_lines(range, include_final_newline: T.unsafe(nil), buffer: T.unsafe(nil)); end

  sig { params(range: ::Parser::Source::Range).returns(::Parser::Source::Range) }
  def range_for_statement_removal(range); end

  sig { params(node: RuboCop::AST::Node).returns(::Parser::Source::Range) }
  def range_with_comments(node); end

  sig { params(node: RuboCop::AST::Node).returns(::Parser::Source::Range) }
  def range_with_comments_and_lines(node); end

  sig { params(range: ::Parser::Source::Range, side: Symbol).returns(::Parser::Source::Range) }
  def range_with_surrounding_comma(range, side = T.unsafe(nil)); end

  sig do
    params(
      range_positional: ::Parser::Source::Range,
      range: ::Parser::Source::Range,
      side: Symbol,
      newlines: T::Boolean,
      whitespace: T::Boolean,
      continuations: T::Boolean,
      buffer: ::Parser::Source::Buffer
    ).returns(::Parser::Source::Range)
  end
  def range_with_surrounding_space(range_positional = T.unsafe(nil), range: T.unsafe(nil), side: T.unsafe(nil), newlines: T.unsafe(nil), whitespace: T.unsafe(nil), continuations: T.unsafe(nil), buffer: T.unsafe(nil)); end

  sig do
    params(
      source_buffer: ::Parser::Source::Buffer,
      line_number: Integer,
      column: T.any(Integer, T::Range[Integer]),
      length: Integer
    ).returns(::Parser::Source::Range)
  end
  def source_range(source_buffer, line_number, column, length = T.unsafe(nil)); end
end

module RuboCop::Cop::Util
  private

  sig { params(range: ::Parser::Source::Range).returns(T::Boolean) }
  def begins_its_line?(range); end

  sig { params(line_source: String).returns(T::Boolean) }
  def comment_line?(line_source); end

  sig { params(node: RuboCop::AST::Node).returns(T::Boolean) }
  def parentheses?(node); end
end

module RuboCop::Ext::Comment
  sig { returns(::Parser::Source::Range) }
  def source_range; end
end

module RuboCop::RSpec::ExpectOffense
  sig { params(correction: String, loop: T::Boolean, source: T.nilable(String)).void }
  def expect_correction(correction, loop: T.unsafe(nil), source: T.unsafe(nil)); end

  sig { void }
  def expect_no_corrections; end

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
