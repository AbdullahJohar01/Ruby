# Problem 5: Input Retry 

attempts = 0

while attempts < 3
  print "Enter an integer: "
  input = gets.chomp

  begin
    number = Integer(input)
    puts "You entered: #{number}"
    break
  rescue ArgumentError
    attempts += 1
    puts "Invalid input! Please enter an integer."

    puts "Too many failed attempts." if attempts == 3
  end
end