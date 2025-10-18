class ApplicationController < ActionController::Base
  private
  def after_sign_in_path_for(resource)
    resource.role.present? ? root_path : onboarding_role_path
  end

  def after_sign_up_path_for(resource)
    after_sign_in_path_for(resource)
  end
end