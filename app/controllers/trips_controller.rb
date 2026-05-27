class TripsController < ApplicationController
  def new
    @trip = Trip.new
  end
 
  def create
    @trip = Trip.new(trip_params)
    if @trip.save
      redirect_to @trip, notice: "Trip created successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end
 
  def show
    @trip = Trip.find(params[:id])
    @total_spent  = @trip.total_spent
    @total_owed   = @trip.total_owed
    @settlements  = @trip.settlements
  end
 
  def index
    if current_user.admin?
      @trips = Trip.all
    else
      trips = []
      Trip.all.each do |trip|
        if trip.users.include?(current_user)
          trips << trip
        end
      end
      @trips = trips
    end
  end

  private
 
  def trip_params
    params.require(:trip).permit(:name, :start_date, :end_date, :participant_usernames)
  end
end
