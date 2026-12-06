class A
  def label = "a"
end
class B
  def label = "b"
end

def evaluate(receiver, callback) = receiver.instance_eval(&callback)
suffix = "!"
callback = proc { |receiver| [self.equal?(receiver), label + suffix] }
p evaluate(A.new, callback)
p evaluate(B.new, callback)

class String
  def evaluate(&block) = instance_eval(&block)
end
class Array
  def evaluate(&block) = instance_eval(&block)
end

p "abc".evaluate { reverse + suffix }
p [1, 2].evaluate { reverse }

class OwnEval
  def instance_eval(&block) = [:own, block.call]
end
p evaluate(OwnEval.new, proc { suffix })
