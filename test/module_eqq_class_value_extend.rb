# `m === K` with m a module held in a value that may be nil and K a class
# that extends m (or whose superclass does): K is an instance of m.
module E; end
module F; end
class K; extend E; end
class L < K; end
class J; end
m = E
m = nil if ARGV.size > 99
p m === K
p m === L
p m === J
p m === K.new
f = F
f = nil if ARGV.size > 99
p f === K
p [K, J, L].map { |c| m === c }
r = case K
    when m then :ext
    else :none
    end
p r
