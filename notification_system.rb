# Problem 6: Notification System

class EmailNotifier
  def send_notification(message)
    puts "Email: #{message}"
  end
end

class SMSNotifier
  def send_notification(message)
    puts "SMS: #{message}"
  end
end

class PushNotifier
  def send_notification(message)
    puts "Push: #{message}"
  end
end

class User
  def initialize(notifier)
    @notifier = notifier
  end

  def notify(message)
    @notifier.send_notification(message)
  end
end

email = EmailNotifier.new
sms = SMSNotifier.new
push = PushNotifier.new

user1 = User.new(email)
user2 = User.new(sms)
user3 = User.new(push)

user1.notify("Welcome!")
user2.notify("Your order is ready.")
user3.notify("You have a new message.")