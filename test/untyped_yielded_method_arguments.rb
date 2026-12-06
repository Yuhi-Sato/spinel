# spinel: gc-stress
def fold_value(value) = value
def bound_value(value) = value

# One call takes a String. The block calls still pass the yielded value.
p fold_value("seed"), bound_value("seed")

values = [1, 2]
values = nil unless ARGV.empty?
p values.inject(0) { |sum, value| sum + fold_value(value) }

seen = []
Array.instance_method(:each).bind_call([1, 2]) { |value| seen << bound_value(value) }
p seen
