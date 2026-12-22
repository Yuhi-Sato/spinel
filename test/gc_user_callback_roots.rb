# Values held while the program's code runs: the end of a Range of objects
# while <=> allocates, and the element a block over an Array or a Hash (one
# method, two kinds of receiver) was given. Fails under SPINEL_GC_STRESS=2.
class V
  include Comparable
  attr_reader :n
  def initialize(n) = @n = n
  def <=>(o) = n <=> ("e".dup; o.n)
  def succ = V.new(n + 1)
  def inspect = "V#{n}"
end
p (V.new(1)..V.new(4)).max
def nexts(c) = c.map { |e| Object.new; e }
p nexts([:a, 1]), nexts([[:b, 2]].to_h)[0]
