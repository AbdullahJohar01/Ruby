puts "Enter temperature in Celsius:"
celsius = gets.chomp.to_f

fahrenheit = celsius * 9 / 5 + 32

puts "#{celsius}°C = #{fahrenheit}°F"