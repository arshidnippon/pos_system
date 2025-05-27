# app/controllers/api/v1/sessions_controller.rb
module Api
    module V1
      class SessionsController < ApplicationController
        skip_before_action :authenticate_user!
  
        def create
          user = User.find_by(email: params[:email])
          if user&.authenticate(params[:password])
            token = JsonWebToken.encode(user_id: user.id)
            render json: { 
              token: token,
              expires_at: 24.hours.from_now.iso8601,
              user: UserSerializer.new(user)
            }, status: :ok
          else
            render json: { error: 'Invalid email or password' }, status: :unauthorized
          end
        end
      end
    end
  end