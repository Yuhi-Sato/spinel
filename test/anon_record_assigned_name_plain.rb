# A Struct or Data class named by a constant through a method's answer, in
# a program with no Class.new: the constant names it all the same.

def id(v) = v

P = id(Data.define(:x, :y))
p P.name
p P.new(1, 2)
p P.new(1, 2).class

S = id(Struct.new(:a))
p S.name
p S.new(1)

anon = Struct.new(:z)
p anon.name
p anon.new(3)
e = Struct.new
p e.new
