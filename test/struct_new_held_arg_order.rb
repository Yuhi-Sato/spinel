# Struct.new(...).new(v, la.call), where the lambda assigns v: CRuby reads
# v before it runs the lambda. A member argument the constructor holds
# ahead of the construction keeps the arguments before it in source order.

def id(v) = v
class Base; end
id(Base).new

v = 1
la = -> { v = 0; 5 }
p Struct.new(:a, :b).new(v, la.call).to_a

S = Struct.new(:a, :b)
v = 1
p S.new(v, la.call).to_a

D = Data.define(:x, :y)
w = 2
lb = -> { w = 9; 7 }
p D.new(w, lb.call).to_h
p D.new(x: w, y: lb.call).to_h

T = Struct.new(:a, :b, :c)
u = 3
lc = -> { u = 4; 6 }
p T.new(10, u, lc.call).to_a
