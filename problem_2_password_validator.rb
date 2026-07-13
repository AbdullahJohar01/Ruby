def valid_password?(password)
    return false if password.length < 8
  
    has_upper = password.match?(/[A-Z]/)
    has_lower = password.match?(/[a-z]/)
    has_number = password.match?(/[0-9]/)
  
    has_upper && has_lower && has_number
  end
  
  puts valid_password?("Hello123")
  puts valid_password?("hello123")
  puts valid_password?("HELLO123")
  puts valid_password?("Hello")