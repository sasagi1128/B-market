class OnboardingController < ApplicationController
  before_action :authenticate_user!

  def role
  end

  def update
    unless %w[supporter entrepreneur].include?(params[:role])
      redirect_to onboarding_role_path, alert: "Please choose your role." and return
    end

    current_user.update!(role: params[:role])
    redirect_to root_path, notice: "Role set to #{current_user.role}."
  end
end