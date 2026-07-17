#problem 2: Log Analyzer

FILE_NAME = "log.txt"

unless File.exist?(FILE_NAME)
  puts "Log file not found."
  exit
end

logs = File.readlines(FILE_NAME)

puts "INFO: #{logs.count { |line| line.start_with?("INFO") }}"
puts "WARNING: #{logs.count { |line| line.start_with?("WARNING") }}"
puts "ERROR: #{logs.count { |line| line.start_with?("ERROR") }}"

errors = logs.select { |line| line.start_with?("ERROR") }
             .map { |line| line.sub("ERROR ", "").chomp }

if errors.empty?
  puts "Most common error: None"
else
  puts "Most common error: #{errors.max_by { |error| errors.count(error) }}"
end

print "\nEnter search term: "
term = gets.chomp.downcase

found = logs.select { |line| line.downcase.include?(term) }

if found.empty?
  puts "No matching lines found."
else
  puts "\nMatching Lines:"
  found.each { |line| puts line }
end