def add(a, b)
  a + b
end

def subtract(a, b)
  a - b
end

def multiply(a, b)
  a * b
end

def divide(a, b)
  if b == 0
    "Error: Cannot divide by zero."
  else
    a / b.to_f
  end
end

puts "Addition: #{add(10, 5)}"
puts "Subtraction: #{subtract(10, 5)}"
puts "Multiplication: #{multiply(10, 5)}"
puts "Division: #{divide(10, 5)}"
puts divide(10, 0)