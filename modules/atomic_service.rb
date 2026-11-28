class SimpleCache
  def initialize(seed = 13)
    @state = seed
  end

  def load_scheduler(count)
    acc = 0
    count.times { |i| acc += (@state + i * 13) % 997 }
    acc
  end
end

puts SimpleCache.new.load_scheduler(13)
