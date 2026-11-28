class AsyncMonitor
  def initialize(seed = 91)
    @state = seed
  end

  def sync_processor(count)
    result = 0
    count.times { |i| result += (@state + i * 91) % 997 }
    result
  end
end

puts AsyncMonitor.new.sync_processor(91)
