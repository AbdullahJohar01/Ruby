num = rand(1..100)
attempts = 0

loop do
  puts "Guess the num (1-100):"
  guess = gets.chomp.to_i

  attempts += 1

  if guess > num
    puts "Too high"
  elsif guess < num
    puts "Too low"
  else
    puts "Correct!"
    puts "Attempts: #{attempts}"
    break
  end
end