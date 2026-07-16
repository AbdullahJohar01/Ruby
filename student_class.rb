# Problem 2: Student Class

class Student
  def initialize
    @grades = []
  end

  def add_grade(grade)
    @grades << grade
  end

  def average
    avg = @grades.sum / @grades.size
    puts avg
  end

  def pass_or_fail
    if @grades.sum / @grades.size >= 50
      puts "Pass"
    else
      puts "Fail"
    end
  end

  def highest
    puts @grades.max
  end

  def lowest
    puts @grades.min
  end
end

student = Student.new

student.add_grade(80)
student.add_grade(60)
student.add_grade(40)

puts "Average:"
student.average

puts "Result:"
student.pass_or_fail

puts "Highest Grade:"
student.highest

puts "Lowest Grade:"
student.lowest