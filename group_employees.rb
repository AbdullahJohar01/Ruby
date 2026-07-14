#problem 5: Group employees

employees = [
  { name: "Aisha", department: "Engineering" },
  { name: "Usman", department: "Sales" },
  { name: "Hamza", department: "Engineering" }
]

grouped = employees.group_by do |employee|
  employee[:department]
end

puts grouped