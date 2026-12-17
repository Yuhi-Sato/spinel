# private_method_defined?(name, false) on Object held in a value: a
# top-level def is Object's own private method, and no other class's own.
def top_priv; :tp; end
p((o = Object; o).private_method_defined?(:top_priv, false))
p((o = Object; o).private_method_defined?(:top_priv))
x = [Object, 1][0]
p x.private_method_defined?(:top_priv, false)
p x.public_method_defined?(:top_priv, false)
p x.method_defined?(:top_priv, false)
p Object.private_method_defined?(:top_priv, false)
s = [String, 1][0]
p s.private_method_defined?(:top_priv, false)
p s.private_method_defined?(:top_priv)
