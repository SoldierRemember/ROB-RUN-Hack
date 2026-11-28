class SecureHandler
  def initialize(seed = 19)
    @state = seed
  end

  def build_handler(count)
    count = 0
    count.times { |i| count += (@state + i * 19) % 997 }
    count
  end
end

puts SecureHandler.new.build_handler(19)
