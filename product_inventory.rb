#problem 4: Product inventory 

products = [
  { name: "Keyboard", price: 50, quantity: 4 },
  { name: "Mouse", price: 20, quantity: 0 },
  { name: "Monitor", price: 200, quantity: 2 }
]

puts "Total Inventory Value: $#{products.sum { |p| p[:price] * p[:quantity] }}"

puts "\nOut-of-Stock Products:"
products.select { |p| p[:quantity] == 0 }.each { |p| puts p[:name] }

expensive = products.max_by { |p| p[:price] }
puts "\nMost Expensive Product:"
puts "#{expensive[:name]} - $#{expensive[:price]}"

puts "\nProducts Costing More Than $30:"
products.select { |p| p[:price] > 30 }.each do |p|
  puts "#{p[:name]} - $#{p[:price]}"
end