#problem 3: CSV Student Report

require "csv"

CSV.open("report.csv", "w") do |report|
  report << ["Name", "Average", "Grade", "Result"]

  CSV.foreach("students.csv", headers: true) do |row|
    scores = [row["Math"], row["English"], row["Science"]].map(&:to_i)
    average = scores.sum / scores.length.to_f

    grade =
      if average >= 90
        "A"
      elsif average >= 80
        "B"
      elsif average >= 70
        "C"
      elsif average >= 60
        "D"
      else
        "F"
      end

    result = average >= 50 ? "Pass" : "Fail"

    report << [row["Name"], average.round(2), grade, result]
  end
end

puts "Report generated successfully!"