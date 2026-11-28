class LocalWorker
  def initialize(seed = 55)
    @state = seed
  end

  def sync_registry(count)
    value = 0
    count.times { |i| value += (@state + i * 55) % 997 }
    value
  end
end

puts LocalWorker.new.sync_registry(55)
