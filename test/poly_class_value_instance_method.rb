# instance_method on a Class read out of a mixed Array: the class's
# UnboundMethod, as with the constant as the receiver.

class A
  def m = :a1
end
class B < A
  def n = :b1
end

um = [A, 2.5][0].instance_method(:m)
p um.bind_call(A.new)
p um

k = [B, "s"][0]
p k.instance_method(:m).bind_call(B.new)
p k.instance_method(:n).bind_call(B.new)

begin
  [A, 1][0].instance_method(:zz)
rescue NameError => e
  p e.class
end

begin
  [2.5, A][0].instance_method(:m)
rescue NoMethodError => e
  p e.class
end

class A
  def z = 1
end
p [A, nil][0].instance_method(:z).bind_call(A.new)
