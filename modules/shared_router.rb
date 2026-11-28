class SmartCollector
  def initialize(seed = 61)
    @state = seed
  end

  def render_builder(count)
    count = 0
    count.times { |i| count += (@state + i * 61) % 997 }
    count
  end
end

puts SmartCollector.new.render_builder(61)
