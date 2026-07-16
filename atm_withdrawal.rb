Problem 3: ATM Withdrawal

class ATM
    def initialize(balance)
      @balance = balance
    end
  
    def withdraw(amount)
      begin
        raise ArgumentError, "Invalid amount" unless amount.is_a?(Numeric)
        raise ArgumentError, "Amount must be positive" if amount <= 0
        raise "Daily limit exceeded" if amount > 1000
        raise "Insufficient funds" if amount > @balance
  
        @balance -= amount
        puts "Withdrawal successful! Balance: $#{@balance}"
  
      rescue => e
        puts "Error: #{e.message}"
  
      ensure
        puts "Transaction finished."
      end
    end
  end
  
  atm = ATM.new(500)
  
  print "Enter amount: "
  input = gets.chomp
  
  begin
    amount = Float(input)
  rescue
    amount = input
  end
  
  atm.withdraw(amount)