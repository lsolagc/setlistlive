class Admin::UsersController < ApplicationController
  allow_unauthenticated_access

  def create
    user = User.new(params.permit(:email_address, :password, :password_confirmation))
    if user.save
      start_new_session_for user
      redirect_to new_session_path, notice: "User created successfully."
    else
      redirect_to new_admin_user_path, alert: "Failed to create user: #{user.errors.full_messages.join(', ')}"
    end
  end

  def new
    redirect_to root_path if Current.user
  end
end
