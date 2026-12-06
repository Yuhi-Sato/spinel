# spinel: gc-stress
class Replacement
  def initialize(events) = (@events = events)
  def to_hash
    @events << :to_hash
    { a: 1 }
  end
end

def argument(events, value)
  events << :argument
  value
end

def install(receiver, value) = receiver.replace(value)

def hash_argument(events)
  events << :hash_argument
  { "a" => 1 }
end

events = []
wrapper = Replacement.new(events)
begin
  {}.freeze.replace(argument(events, wrapper))
rescue FrozenError => error
  p error.class, events
end

events.clear
same_layout = { old: 2 }.freeze
begin
  same_layout.replace(argument(events, wrapper))
rescue FrozenError => error
  p error.class, events
end

events.clear
dest = { b: 2 }
dest = [] unless ARGV.empty?
returned = install(dest, argument(events, wrapper))
p returned.equal?(dest), dest, events

events.clear
typed = { "b" => 2 }.freeze
begin
  typed.replace(hash_argument(events))
rescue FrozenError => error
  p error.class, events
end
