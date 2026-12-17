# C.method(s), with s a local holding the name of an alias made in
# `class << self`: the class method the alias names.

class C
  def self.a = 1
  class << self
    alias b a
    alias_method :c, :a
  end
end
class D < C
  def self.a = 2
end

s = :b
p C.method(s).name
p C.method(s).call
t = :c
p C.method(t).call
p D.method(s).call
p D.method(s).owner
u = :zz
begin
  C.method(u)
rescue NameError => e
  p e.class
end
