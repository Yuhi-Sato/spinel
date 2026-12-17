# `super(...)` handing keywords to a parent method that takes none: CRuby
# counts them as one more positional and raises ArgumentError before the
# parent runs. The forward dropped them and ran the parent.

class P
  def yk(a) = yield(a)
  def yb(a) = yield(a)
  def pl(a) = a * 2
  def kw(a, z:) = yield(a + z)
end

class R < P
  def yk(...) = super(...)
  def yb(...) = super(...)
  def pl(...) = super(...)
  def kw(...) = super(...)
end

# with a block
p((R.new.yk(1, z: 3) { |x| x + 1 } rescue $!))
# without one: the count is judged before the yield
p((R.new.yb(1, z: 3) rescue $!))
# a parent that does not yield
p((R.new.pl(1, z: 3) rescue $!))
# a parent that takes the keyword runs
p R.new.kw(1, z: 3) { |x| x * 10 }
