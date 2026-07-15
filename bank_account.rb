# Problem 1: Bank Account 

class BankAccount
  attr_reader :balance

  def initialize
    @balance = 0
    @history = []
  end

  def deposit(amount)
    if amount > 0
      @balance += amount
      @history.push("Deposited #{amount}")
    else
      puts "Deposit must be positive."
    end
  end

  def withdraw(amount)
    if amount <= @balance
      @balance -= amount
      @history.push("Withdrew #{amount}")
    else
      puts "Not enough balance."
    end
  end

  def transaction_history
    puts @history
  end
end

account = BankAccount.new

account.deposit(500)
account.withdraw(200)
account.deposit(-10)
account.withdraw(400)

puts "Balance: #{account.balance}"
account.transaction_history