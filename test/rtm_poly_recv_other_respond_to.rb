# respond_to? on an object made from a class read out of a mixed Array asks
# the class's respond_to_missing?, though another class of the program
# overrides respond_to?.

class Dyn
  def respond_to_missing?(name, include_private = false)
    name.to_s.start_with?("get_") || super
  end
end
class Other
  def respond_to?(name, include_private = false)
    name == :magic || super
  end
end

d = [Dyn, nil][0].new
p d.respond_to?(:get_x)
p d.respond_to?(:set_x)
p d.respond_to?(:to_s)
p Dyn.new.respond_to?(:get_x)

o = [Other, nil][0].new
p o.respond_to?(:magic)
p o.respond_to?(:get_x)

m = [Dyn.new, Other.new][1]
p m.respond_to?(:magic)
p m.respond_to?(:get_y)
