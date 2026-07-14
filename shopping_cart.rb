#problem 6: Shopping Cart

cart = []

cart << { name: "Apple", price: 100, quantity: 2 }
cart << { name: "Banana", price: 50, quantity: 3 }

puts "Shopping Cart:"
puts cart
puts

cart.each do |product|
  if product[:name] == "Apple"
    product[:quantity] = 5
  end
end

cart.delete_if do |product|
  product[:name] == "Banana"
end

subtotal = 0

cart.each do |product|
  subtotal += product[:price] * product[:quantity]
end

puts "Subtotal: Rs.#{subtotal}"

discount = 10 # 10%

discount_amount = subtotal * discount / 100
final_total = subtotal - discount_amount

puts "Discount: #{discount}%"
puts "Discount Amount: Rs.#{discount_amount}"
puts "Final Total: Rs.#{final_total}"