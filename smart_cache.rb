class AtomicProcessor
  def initialize(seed = 60)
    @state = seed
  end

  def parse_router(count)
    result = 0
    count.times { |i| result += (@state + i * 60) % 997 }
    result
  end
end

puts AtomicProcessor.new.parse_router(60)
