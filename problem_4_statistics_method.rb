def calculate_statistics(*numbers)
  {
    count: numbers.length,
    sum: numbers.sum,
    average: numbers.sum.to_f / numbers.length,
    minimum: numbers.min,
    maximum: numbers.max
  }
end

result = calculate_statistics(10, 20, 30, 40)

puts result