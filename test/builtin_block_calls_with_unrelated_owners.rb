# A later class definition does not change an earlier call.
def extremes(values) = values.max(2) { |left, right| left <=> right }
p extremes([1, 3, 2])

class Stats
  def max(n) = [:max, n]
  def min(n) = [:min, n]
end

p extremes(1..4)
p (1..4).min(2) { |x, y| x <=> y }
p({ a: 3, b: 7 }.max(1) { |x, y| x[1] <=> y[1] })
p extremes(Stats.new)

h = [{a: 1}, 1][0]
p h.to_h { |key| [key, 7] }
def visit(value)
  value.map! { |element| element } if value.is_a?(Array)
  value
end
p visit([1, [2]])
p visit(3)

class Unrelated
  def to_h = {}
  def map! = nil
end

BuiltStats = Class.new do
  def max(*) = 9
end
p [3, 1, 2].max(2) { |left, right| left <=> right }
p extremes(BuiltStats.new)
