#problem 7: Nested Data Search

customers = [
  { name: "Ali", orders: [{ product: "Laptop", amount: 1000 }, { product: "Mouse", amount: 25 }] },
  { name: "Ahmed", orders: [{ product: "Phone", amount: 700 }, { product: "Headphones", amount: 100 }] }
]

customer = customers.find { |c| c[:name] == "Ali" }

puts "Orders: #{customer[:orders]}"

customers.each do |c|
  puts "#{c[:name]} spent: $#{c[:orders].sum { |o| o[:amount] }}"
end

highest = customers.max_by { |c| c[:orders].sum { |o| o[:amount] } }
puts "Highest Spender: #{highest[:name]}"

puts "Products: #{customer[:orders].map { |o| o[:product] }.join(", ")}"