# spinel: gc-stress
def install(receiver, source) = receiver.replace(source.merge({}))

source = Hash.new { |hash, key| hash[key] = [] }
dest = { a: 1 }
dest = [1] unless ARGV.empty?
alias_dest = dest
p install(dest, source).equal?(alias_dest)
dest[:missing] << :added
p alias_dest[:missing], source.key?(:missing)

class Wrapper
  attr_reader :calls
  def initialize = (@calls = 0)
  def to_hash
    @calls += 1
    { a: 1 }
  end
end

wrapper = Wrapper.new
frozen_dest = {}.freeze
begin
  frozen_dest.replace(wrapper)
rescue FrozenError => error
  p error.class, wrapper.calls
end
dest.replace(wrapper)
p dest, wrapper.calls
