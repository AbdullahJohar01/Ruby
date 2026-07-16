# Problem: Implement a safe division function in Ruby that handles division by zero.

def safe_divide(a, b)
  begin
    raise ArgumentError, "Inputs must be numbers." unless a.is_a?(Numeric) && b.is_a?(Numeric)

    result = a / b

    "Result: #{result}"
  rescue ZeroDivisionError
    "Error: Cannot divide by zero."
  rescue ArgumentError => e
    "Error: #{e.message}"
  end
end

# Test Cases
puts safe_divide(10, 2)
puts safe_divide(10, 0)
puts safe_divide("10", 2)
puts safe_divide(20, 5)