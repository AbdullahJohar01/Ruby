#problem 1: Notes Application

FILE_NAME = "notes.txt"

loop do
  puts "\n===== Notes Application ====="
  puts "1. Add Note"
  puts "2. List Notes"
  puts "3. Delete Note"
  puts "4. Search Notes"
  puts "5. Exit"

  print "Choose an option: "
  choice = gets.chomp

  case choice
  when "1"
    print "Enter your note: "
    File.open(FILE_NAME, "a") { |file| file.puts(gets.chomp) }
    puts "Note added successfully!"

  when "2"
    if !File.exist?(FILE_NAME) || File.read(FILE_NAME).strip.empty?
      puts "No notes found."
    else
      puts "\nYour Notes:"
      File.readlines(FILE_NAME).each_with_index do |note, i|
        puts "#{i + 1}. #{note.chomp}"
      end
    end

  when "3"
    if !File.exist?(FILE_NAME) || File.readlines(FILE_NAME).empty?
      puts "No notes found."
    else
      notes = File.readlines(FILE_NAME)
      puts "\nYour Notes:"
      notes.each_with_index { |note, i| puts "#{i + 1}. #{note.chomp}" }

      print "Enter note number to delete: "
      index = gets.chomp.to_i - 1

      if index.between?(0, notes.length - 1)
        notes.delete_at(index)
        File.write(FILE_NAME, notes.join)
        puts "Note deleted successfully!"
      else
        puts "Invalid note number."
      end
    end

  when "4"
    if !File.exist?(FILE_NAME)
      puts "No notes found."
    else
      print "Enter keyword: "
      keyword = gets.chomp.downcase
      found = false

      File.readlines(FILE_NAME).each_with_index do |note, i|
        if note.downcase.include?(keyword)
          puts "#{i + 1}. #{note.chomp}"
          found = true
        end
      end

      puts "No matching notes found." unless found
    end

  when "5"
    puts "Goodbye!"
    break

  else
    puts "Invalid choice. Try again."
  end
end