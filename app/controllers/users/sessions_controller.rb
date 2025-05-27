# app/controllers/users/sessions_controller.rb
class Users::SessionsController < Devise::SessionsController
    layout 'auth' # Optional: Create a special layout for auth pages
  
    def new
      super
    end
  end