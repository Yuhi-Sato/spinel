# super_method on a Method held in a local that may also be nil.
class Par
  def f = 1
  def self.make(s) = "par #{s}"
end
class Child < Par
  def f = 2
  def self.make(s) = "child #{s}"
end
k = Child.new.method(:f)
k = nil if ARGV.size > 99
p k.super_method.call
p k.super_method.owner
m = Child.method(:make)
m = nil if ARGV.size > 99
p m.super_method.call("x")
j = Par.new.method(:f)
j = nil if ARGV.size > 99
p j.super_method
n = Child.new.method(:f)
n = nil if ARGV.size < 99
begin
  n.super_method
rescue NoMethodError => e
  p e.message
end
