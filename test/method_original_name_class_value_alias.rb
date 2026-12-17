# Method#original_name of an alias, on an object made through a class held
# in a local: the name the def gives the method.
class C
  def x = 1
  alias z x
  alias_method :w, :x
  def plain = 2
end
class D < C; end
k = C
o = k.new
p o.method(:z).original_name
p o.method(:w).original_name
p o.method(:plain).original_name
p o.method(:z).name
j = D
q = j.new
p q.method(:z).original_name
