# != and == on an Integer or a Float that may be nil, with == reopened in
# Integer and Float: the program's == answers, and != negates it.
class Float; def ==(o) = :flt_eq; end
class Integer; def ==(o) = o.is_a?(Integer) && o > 5; end
x = 1.5
x = nil if ARGV.size > 99
p x != 2.5
p x == 2.5
y = 1
y = nil if ARGV.size > 99
p y != 2
p y != 9
p y == 9
w = 2.0
w = nil if ARGV.size > 99
p [w].map { |v| v != 1.0 }
