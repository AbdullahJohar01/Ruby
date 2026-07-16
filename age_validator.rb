# Problem 2: Implement an age validator function in Ruby that checks if the provided age is a valid number and within a reasonable range (0-120).

# Custom Exceptions
class InvalidAgeError < StandardError
end

class UnrealisticAgeError < StandardError
end

def validate_age(age)
  begin
    raise InvalidAgeError, "Age must be an integer." unless age.is_a?(Integer)

    raise InvalidAgeError, "Age cannot be negative." if age < 0

    raise UnrealisticAgeError, "Age cannot exceed 130." if age > 130

    "Valid age: #{age}"
  rescue InvalidAgeError, UnrealisticAgeError => e
    "Error: #{e.message}"
  end
end

# Test Cases
puts validate_age(25)
puts validate_age(-5)
puts validate_age(150)
puts validate_age("20")