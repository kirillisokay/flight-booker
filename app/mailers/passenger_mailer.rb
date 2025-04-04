class PassengerMailer < ApplicationMailer
  default from: "kirillisokay@example.com"
  layout "mailer"

  def confirmation_email
    @passenger = params[:passenger]
    mail(to: @passenger.email, subjet: "Your booking was succsessfully accepted!")
  end
end
