# A reopened Array that adds its own each, with Array.new anywhere in the
# program: the boxed to_a dispatcher has no arm of the reopening (its
# values are Arrays), so the program builds.

class Array
  def each
    yield self[0]
  end
end
[3].each { |e| p e }
p Array.new
p Array.new(2)
a = [Array.new(1, 7), "s"][0]
p a.to_a
p [*a]

class Pair
  def to_a = [:x, :y]
end
o = [Pair.new, 1][0]
p [*o]
