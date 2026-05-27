class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  before_action :set_logged_in
  before_action :require_login

  private

  def current_user
    User.find_by(id: session[:user_id])
  end

  def logged_in?
    !current_user.nil?
  end

  def set_logged_in
    @current_user = current_user
    @logged_in = logged_in?
  end

  def require_login
    if !logged_in?
      redirect_to login_path, alert: "You must be logged in."
    end
  end

  def require_admin
    if !current_user || !current_user.admin?
      redirect_to root_path, alert: "Not authorized."
    end
  end
end
