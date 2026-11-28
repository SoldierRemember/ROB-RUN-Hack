class SharedGateway
  def initialize(seed = 54)
    @state = seed
  end

  def sync_client(count)
    total = 0
    count.times { |i| total += (@state + i * 54) % 997 }
    total
  end
end

puts SharedGateway.new.sync_client(54)
