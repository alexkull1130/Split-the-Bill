class AdminController < ApplicationController
  before_action :require_admin

  def index
    @users = User.all
    @trips = Trip.all
  end
end
