# A Struct or Data class that reaches its constant through a method's
# answer is named by the constant, as a Class.new class is.

def id(v) = v

P = id(Data.define(:x, :y))
p P.name
p P.new(1, 2)
p P
p P.new(1, 2).class

S = id(Struct.new(:a))
p S.name
p S.new(1)
puts S.to_s

C = id(Class.new)
p C.name

anon = Struct.new(:z)
p anon.name
p anon.new(3).to_a

Q = Struct.new(:q)
p Q.name
p Q.new(4)
