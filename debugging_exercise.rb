# Problem 4: Debugging Exercise

def greet(name)
  puts "Hello, #{name}!"
end

numbers = [1, 2, 3, 4, 5]

# 1. Wrong variable name
puts user_nam

# 2. Incorrect comparison
age = "18"
if age == 18
  puts "Adult"
end

# 3. Off-by-one loop
(0..numbers.length).each do |i|
  puts numbers[i] * 2
end

# 4. Method receiving the wrong number of arguments
greet("Abdullah", "Ali")

# 5. Nil access
person = nil
puts person.upcase

# 6. Incorrect collection method
puts numbers.fetch(10)