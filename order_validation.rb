# Problem 5: Order Validation

def validate_order(order, discount)
    raise "Order is empty" if order.empty?
  
    order.each do |item|
      raise "Negative quantity" if item[:quantity] < 0
      raise "Missing product price" if item[:price].nil?
    end
  
    raise "Invalid discount" if discount < 0 || discount > 100
  
    puts "Order is valid!"
  end
  
  order = [
    { name: "Laptop", quantity: 2, price: 500 },
    { name: "Mouse", quantity: 1, price: 20 }
  ]

  order2 = []
  
  begin
    validate_order(order, 10)
    validate_order(order2, 10)
  rescue => e
    puts e.message
  end