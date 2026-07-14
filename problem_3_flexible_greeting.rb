def greet(name, greeting: "Hello", punctuation: "!")
  "#{greeting}, #{name}#{punctuation}"
end

puts greet("Sara")
puts greet("Sara", greeting: "Welcome", punctuation: ".")