# typed: true

class ActiveRecord::Base
  # @shim: this is included at runtime https://github.com/rails/globalid/blob/v1.0.0/lib/global_id/railtie.rb#L38
  include GlobalID::Identification
end

module GlobalID::Identification
  # @version < 1.5.0
  sig { params(options: T::Hash[T.untyped, T.untyped]).returns(GlobalID) }
  def to_gid(options = {}); end

  # @version >= 1.5.0
  sig { params(args: T::Hash[T.untyped, T.untyped], kwargs: T.untyped, blk: T.untyped).returns(GlobalID) }
  def to_gid(*args, **kwargs, &blk); end

  # @version < 1.5.0
  sig { params(options: T::Hash[T.untyped, T.untyped]).returns(String) }
  def to_gid_param(options = {}); end

  # @version >= 1.5.0
  sig { params(args: T::Hash[T.untyped, T.untyped], kwargs: T.untyped, blk: T.untyped).returns(String) }
  def to_gid_param(*args, **kwargs, &blk); end

  sig { params(options: T::Hash[T.untyped, T.untyped]).returns(GlobalID) }
  def to_global_id(options = {}); end

  # @version < 1.5.0
  sig { params(options: T::Hash[T.untyped, T.untyped]).returns(SignedGlobalID) }
  def to_sgid(options = {}); end

  # @version >= 1.5.0
  sig { params(args: T::Hash[T.untyped, T.untyped], kwargs: T.untyped, blk: T.untyped).returns(SignedGlobalID) }
  def to_sgid(*args, **kwargs, &blk); end

  # @version < 1.5.0
  sig { params(options: T::Hash[T.untyped, T.untyped]).returns(String) }
  def to_sgid_param(options = {}); end

  # @version >= 1.5.0
  sig { params(args: T::Hash[T.untyped, T.untyped], kwargs: T.untyped, blk: T.untyped).returns(String) }
  def to_sgid_param(*args, **kwargs, &blk); end

  sig { params(options: T::Hash[T.untyped, T.untyped]).returns(SignedGlobalID) }
  def to_signed_global_id(options = {}); end
end
