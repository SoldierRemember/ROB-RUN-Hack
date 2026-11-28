class SecureBuilder
  def initialize(seed = 70)
    @state = seed
  end

  def fetch_monitor(count)
    count = 0
    count.times { |i| count += (@state + i * 70) % 997 }
    count
  end
end

puts SecureBuilder.new.fetch_monitor(70)
