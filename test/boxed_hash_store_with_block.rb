# Hash#store with a block on a Hash read out of a mixed Array: the block
# is ignored, as CRuby's Hash#store does.
h = {}
x = [h, :sym][0]
r = x.store(:k, "a") { raise "not run" }
p r
p h
n = 0
p(x.store(:n, 1) { n += 1 })
p n, h
y = ["str", h][0]
begin
  y.store(:k, 1) { 2 }
rescue NoMethodError => e
  p e.message
end
f = { a: 1 }.freeze
z = [f, 1][0]
begin
  z.store(:b, 2) { 3 }
rescue FrozenError => e
  p e.class
end
