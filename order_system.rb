# Problem 7: Order System

class Product
  attr_accessor :price

  def initialize(price)
    @price = price
  end
end

class OrderItem
  def initialize(product, quantity)
    @product = product
    @quantity = quantity > 0 ? quantity : 1
  end

  def total
    @product.price * @quantity
  end
end

class Discount
  def calculate(amount)
    amount * 0.10
  end
end

class Customer
  def initialize(name)
    @name = name
  end
end

class Order
  def initialize(customer)
    @items = []
    @status = "Pending"
  end

  def add_item(item)
    @items << item
  end

  def total
    subtotal = @items.sum(&:total)
    discount = Discount.new.calculate(subtotal)
    tax = subtotal * 0.05

    puts "Subtotal: #{subtotal}"
    puts "Discount: #{discount}"
    puts "Tax: #{tax}"
    puts "Final Total: #{subtotal - discount + tax}"
  end

  def status(status)
    @status = status
    puts "Order Status: #{@status}"
  end
end

product = Product.new(50000)
customer = Customer.new("Ali")

order = Order.new(customer)
order.add_item(OrderItem.new(product, 2))

order.total
order.status("Shipped")