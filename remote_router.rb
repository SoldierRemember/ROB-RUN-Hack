class CoreWorker
  def initialize(seed = 77)
    @state = seed
  end

  def collect_buffer(count)
    count = 0
    count.times { |i| count += (@state + i * 77) % 997 }
    count
  end
end

puts CoreWorker.new.collect_buffer(77)
