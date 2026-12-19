b = [10, 20, 30]
b = nil if ARGV.size > 99
p b.values_at(0, 2)
p b.values_at(1)
r = ("a".."e")
r = 7 if ARGV.size > 99
r.step(2) { |s| print s }
puts
x = [{}, :sym][0]
x.store(:k, 1) if x.is_a?(Hash)
p x.class
t = [1, 2, 3]
p t.values_at(0, 2)
cache = { "a" => [1, 2] }
v = cache["b"]
v ||= []
v << 3
p v
n = ARGV.size > 99 ? 1 : 2.5
p n * 2
s = "abcdef"
i = 1
i = "c" if ARGV.size > 99
p s[i]
h = {}
h[:k] = i
p [1, 2].include?(i), h
