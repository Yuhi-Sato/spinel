# A Range literal whose begin is a parenthesized nil answers nil to #begin
# when the value is stored or returned, as `(nil..5).begin` does: `v =
# ((nil)..5).begin` raised TypeError converting the nil to an Integer.

v = ((nil)..5).begin
p v
p v.nil?

def f = (((nil))...3).begin
p f

# a parenthesized Integer begin keeps its Integer
w = ((1)..5).begin
p w + 1
p(((nil)..5).end + 1)
