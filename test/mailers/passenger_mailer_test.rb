require "test_helper"

class PassengerMailerTest < ActionMailer::TestCase
  def confirmation_email
    PassengerMailer.with(passender: Passenger.first).confirmation_email
  end
end
