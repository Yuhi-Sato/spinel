# `(f; x)` where its owner evaluates it first: a receiver, a written value, a
# first argument. The statements run ahead of the owner, so the operand is
# read as the plain form is.
b = [1, 2]
("e".dup; b).replace([3.5])
p b
g = {1 => 2}
(Object.new; g).default_proc = nil
p g[5]
p ("e".dup; [1.5].map { |x| x }).concat([1])
e = (1; (1..4).enum_for(:find_all))
p e.each(&:even?)
def d(n) = n
p((Object.new; method(:d)).receiver.equal?(self))

# the order stays
def say(x) = (puts x; x)
p((say(1); [say(2)]).push(say(3)))
s = nil
p s&.foo((say(:never); 1))
x = 1
p [x, (x = 2; x)]
a = [0]
p defined?((0; a)[0])
