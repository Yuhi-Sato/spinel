# An index object with to_int into a String, a Symbol or an Array held in a
# value that may hold another type: the index is the Integer to_int answers.
class Idx
  def initialize(i) = @i = i
  def to_int = @i
end
class Plain; end
s = "abcdef"
s = 1 if ARGV.size > 99
p s[Idx.new(1)]
p s[Idx.new(-1)]
p s[Idx.new(9)]
a = [10, 20, 30]
a = 1 if ARGV.size > 99
p a[Idx.new(1)]
p a[Idx.new(-3)]
p a[Idx.new(5)]
y = :hello
y = 1 if ARGV.size > 99
p y[Idx.new(4)]
[s, a].each do |v|
  begin
    v[Plain.new]
  rescue TypeError => e
    p e.message
  end
end
