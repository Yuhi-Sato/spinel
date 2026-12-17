# A method's own rest handed on as `o.m(*a)`, where o may be an Array or an
# object of the program's whose `m` takes a rest: the object's method takes
# every argument, and the Array's builtin its own counts. The forward was cut
# to Array#last's counts, and the object's call raised ArgumentError.

def id(v) = v

class Ends
  def last(*a) = [:own_last, a]
end

def ls(o, *a) = o.last(*a)
p ls([3, 1, 2], 2)
p ls(id(Ends).new, 1, 2)
p ls(id(Ends).new)
p ls([3, 1, 2])
p((ls([3, 1, 2], 1, 2) rescue $!))

# a receiver that is only ever an Array keeps the builtin's counts
def la(o, *a) = o.last(*a)
p la([4, 5, 6], 2)
p la([4, 5, 6])
p((la([4, 5, 6], 1, 2) rescue $!))
p Ends.new.last(7)

# a private method of the name, the call going to method_missing
class Sized
  def method_missing(n, *a) = [:mm, n, a]
  private def first(*) = :private_first
end
def fs(o, *a) = o.first(*a)
p fs([3, 1, 2], 2)
p fs(id(Sized.new), 2)
