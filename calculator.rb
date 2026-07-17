# Create a Ruby Calculator

class Calculator
    attr_reader :history
  
    def initialize
      @history = []
      @memory = 0
    end
  
    def start
      puts "====================================="
      puts "           RUBY CALCULATOR"
      puts "====================================="
  
      loop do
        display_menu
  
        print "\nChoose an option: "
        choice = gets.chomp
  
        case choice
        when "1" then calculate(:+)
        when "2" then calculate(:-)
        when "3" then calculate(:*)
        when "4" then calculate(:/)
        when "5" then calculate(:%)
        when "6" then calculate(:**)
        when "7" then square_root
        when "8" then show_history
        when "9" then memory_menu
        when "10"
          puts "\nThank you for using the calculator!"
          break
        else
          puts "Invalid choice!"
        end
      end
    end
  
    private
  
    def display_menu
      puts "\n----------- MENU -----------"
      puts "1.  Addition"
      puts "2.  Subtraction"
      puts "3.  Multiplication"
      puts "4.  Division"
      puts "5.  Modulus"
      puts "6.  Power"
      puts "7.  Square Root"
      puts "8.  View History"
      puts "9.  Memory"
      puts "10. Exit"
    end
  
    def get_number(message)
      loop do
        print message
        input = gets.chomp
  
        begin
          return Float(input)
        rescue ArgumentError
          puts "Invalid number! Please try again."
        end
      end
    end
  
    def calculate(operator)
      num1 = get_number("Enter first number: ")
      num2 = get_number("Enter second number: ")
  
      begin
        result =
          case operator
          when :+ then num1 + num2
          when :- then num1 - num2
          when :* then num1 * num2
          when :/
            raise ZeroDivisionError, "Cannot divide by zero." if num2 == 0
            num1 / num2
          when :%
            raise ZeroDivisionError, "Cannot perform modulus by zero." if num2 == 0
            num1 % num2
          when :**
            num1**num2
          end
  
        puts "\nResult = #{result}"
  
        @history << "#{num1} #{operator} #{num2} = #{result}"
  
      rescue ZeroDivisionError => e
        puts "Error: #{e.message}"
      end
    end
  
    def square_root
      number = get_number("Enter a number: ")
  
      if number < 0
        puts "Cannot calculate square root of a negative number."
        return
      end
  
      result = Math.sqrt(number)
  
      puts "\nResult = #{result}"
  
      @history << "√#{number} = #{result}"
    end
  
    def show_history
      puts "\n======= HISTORY ======="
  
      if @history.empty?
        puts "No calculations performed."
      else
        @history.each_with_index do |entry, index|
          puts "#{index + 1}. #{entry}"
        end
      end
    end
  
    def memory_menu
      puts "\n------ MEMORY ------"
      puts "Current Memory = #{@memory}"
  
      puts "1. Store"
      puts "2. Recall"
      puts "3. Clear"
  
      print "Choice: "
      choice = gets.chomp
  
      case choice
      when "1"
        @memory = get_number("Enter value to store: ")
        puts "Stored successfully."
  
      when "2"
        puts "Memory Value = #{@memory}"
  
      when "3"
        @memory = 0
        puts "Memory cleared."
  
      else
        puts "Invalid option."
      end
    end
  end
  
  calculator = Calculator.new
  calculator.start