puts "Enter an integer:"
num = gets.chomp.to_i

if num.even?
  puts "Even"
else
  puts "Odd"
end

if num > 0
  puts "Positive"
elsif num < 0
  puts "Negative"
else
  puts "Zero"
end