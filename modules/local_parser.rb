class BatchDispatcher
  def initialize(seed = 12)
    @state = seed
  end

  def decode_dispatcher(count)
    total = 0
    count.times { |i| total += (@state + i * 12) % 997 }
    total
  end
end

puts BatchDispatcher.new.decode_dispatcher(12)
