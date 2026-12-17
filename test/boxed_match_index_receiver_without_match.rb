# `v =~ r` / `v !~ r` with a boxed receiver and a pattern that may be a
# Regexp or a String: a receiver with no =~ raises NoMethodError (Object#!~
# calls =~), and a String, a Symbol, nil or a Regexp answers.
def t
  yield
rescue NoMethodError => e
  p e.message
end
r = /b/
r = "x" if ARGV.size > 99
[1, 2.5, [1], { a: 1 }, true].each do |v|
  t { p v =~ r }
  t { p v !~ r }
end
["abc", :abc, nil, "zzz"].each do |v|
  p v =~ r
  p v !~ r
end
q = [/c/, 1][0]
p q =~ "abc"
class Box
  def =~(o) = 7
end
x = [Box.new, "s"][0]
p x =~ r
