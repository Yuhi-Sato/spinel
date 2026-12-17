# String#scan with a block that grows the subject: CRuby's "string modified"
# at the turn the block returns from, with a pattern that may be a Regexp or
# a String, and with a block that takes no parameter.
def t
  yield
rescue RuntimeError => e
  p e.message
end
s = +"ab"
acc = []
re = /./
re = "x" if ARGV.size > 99
t { s.scan(re) { |m| acc << m; s << "z" if acc.size == 1 } }
p acc
s = +"ab"
t { s.scan("a") { s << "z" } }
s = +"aab"
t { s.scan(re) { s << "z" } }
s = +"aab"
n = 0
t { s.scan(re) { |m| n += 1 } }
p n, s
s = +"aab"
t { s.scan(re) { |m| m << "q"; p m } }
s = +"abc"
t { s.scan(re) { |m| s.upcase! } }
p s
