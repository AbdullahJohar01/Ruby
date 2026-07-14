#problem 3: Student results 

students = [
  { name: "Ali", score: 75 },
  { name: "Sara", score: 92 },
  { name: "John", score: 58 }
]

puts "Students who passed:"
puts students.select { |s| s[:score] >= 60 }.map { |s| s[:name] }

puts "\nStudents who failed:"
puts students.select { |s| s[:score] < 60 }.map { |s| s[:name] }

top = students.max_by { |s| s[:score] }
puts "\nHighest-scoring student:"
puts "#{top[:name]} - #{top[:score]}"

avg = students.sum { |s| s[:score] } / students.size.to_f
puts "\nAverage score:"
puts avg

puts "\nStudents sorted by score:"
students.sort_by { |s| -s[:score] }.each do |s|
  puts "#{s[:name]} - #{s[:score]}"
end