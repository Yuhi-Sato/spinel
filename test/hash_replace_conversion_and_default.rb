# spinel: gc-stress
class Wrapper
  attr_reader :calls

  def initialize(hash)
    @hash = hash
    @calls = 0
  end

  def to_hash
    @calls += 1
    @hash
  end
end

class Hash
  def replace_defaults(other) = replace(other.merge(self))
  def replace_directly(other) = replace(other)
end

source = Hash.new { |hash, key| hash[key] = [] }
target = { old: 1 }
original = target
p target.replace_defaults(source).equal?(original)
target[:list] << :added
p target[:list], source.key?(:list)
target.replace_directly(source)
p target[:next], target.key?(:next), source.key?(:next)

wrapper = Wrapper.new({ answer: 42 })
dest = {}
p dest.replace(wrapper).equal?(dest), dest, wrapper.calls
begin
  dest.replace(Wrapper.new(1))
rescue TypeError => error
  p error.class, dest
end

def install(receiver, source) = receiver.replace(source.merge({}))
mixed = { a: 1 }
mixed = [1] unless ARGV.empty?
install(mixed, source)
p mixed[:new], mixed.key?(:new), source.key?(:new)
