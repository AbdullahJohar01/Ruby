# Problem 3: Employee Hierarchy

class Employee
    def initialize(name)
      @name = name
    end
  
    def salary
      0
    end
  end
  
  class FullTimeEmployee < Employee
    def initialize(name, monthly_salary)
      super(name)
      @monthly_salary = monthly_salary
    end
  
    def salary
      @monthly_salary
    end
  end
  
  class PartTimeEmployee < Employee
    def initialize(name, hours, rate)
      super(name)
      @hours = hours
      @rate = rate
    end
  
    def salary
      @hours * @rate
    end
  end
  
  full_time = FullTimeEmployee.new("Ali", 50000)
  part_time = PartTimeEmployee.new("Ahmed", 40, 500)
  
  puts "Full-Time Salary: #{full_time.salary}"
  puts "Part-Time Salary: #{part_time.salary}"