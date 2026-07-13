def repeat(times)
  times.times do |number|
    yield(number + 1)
  end
end

repeat(3) do |number|
  puts "Execution #{number}"
end