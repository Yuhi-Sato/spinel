# A case statement on an Integer with an imaginary `when` whose part is a
# Float or a Rational: the part was read as zero, so `when 1.0i` matched 0.
# An imaginary label matches an Integer only when its part is zero.

def fimag(n)
  case n
  when 1.0i then :one_f
  when 2ri then :two_r
  when 0.0i then :zero_f
  else :other
  end
end

def show(n)
  case n
  when 1.5i then puts "one and a half"
  when 0ri then puts "zero r"
  else puts "other"
  end
end

p fimag(0), fimag(1), fimag(2)
show(0)
show(1)
