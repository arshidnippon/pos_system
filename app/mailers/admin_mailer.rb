# app/mailers/admin_mailer.rb
class AdminMailer < ApplicationMailer
    def stock_alert(notification)
      @product = notification.params[:product]
      @message = notification.message
      
      mail(
        to: User.admin.pluck(:email),
        subject: notification.email_subject
      )
    end
  end