# Problem 4: Library System 

class Book
  attr_accessor :title, :available

  def initialize(title)
    @title = title
    @available = true
  end
end

class Member
  attr_accessor :name

  def initialize(name)
    @name = name
  end
end

class Library
  def borrow(book, member)
    if book.available
      book.available = false
      puts "#{member.name} borrowed #{book.title}"
    else
      puts "Book is not available"
    end
  end

  def return_book(book)
    book.available = true
    puts "#{book.title} returned"
  end
end

class Loan
  def initialize(book, member)
    @book = book
    @member = member
  end

  def show
    puts "#{@book.title} is borrowed by #{@member.name}"
  end
end

book = Book.new("Ruby Basics")
member = Member.new("Ali")
library = Library.new

library.borrow(book, member)
library.borrow(book, member)

loan = Loan.new(book, member)
loan.show

library.return_book(book)