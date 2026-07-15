# Problem 5: Payment Processing

class CreditCardPayment
  def process(amount)
    puts "Paid #{amount} using Credit Card"
  end
end

class PayPalPayment
  def process(amount)
    puts "Paid #{amount} using PayPal"
  end
end

class BankTransferPayment
  def process(amount)
    puts "Paid #{amount} using Bank Transfer"
  end
end

class Checkout
  def pay(payment, amount)
    payment.process(amount)
  end
end

checkout = Checkout.new

card = CreditCardPayment.new
paypal = PayPalPayment.new
bank = BankTransferPayment.new

checkout.pay(card, 1000)
checkout.pay(paypal, 2000)
checkout.pay(bank, 3000)