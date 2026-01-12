class ApplicationController < ActionController::Base
  helper_method :current_user

  def current_user
    return nil unless session[:user_id]
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def require_login
    redirect_to login_path, alert: "Please log in" unless current_user
  end

  def require_permission!(key)
    unless current_user&.has_permission?(key)
      render plain: "Forbidden", status: :forbidden
    end
  end
end
