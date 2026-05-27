class ExpensesController < ApplicationController
  before_action :set_trip

  def index
    @expenses = @trip.expenses
  end

  def new
    @expense = @trip.expenses.build
  end

  def create
    @expense = @trip.expenses.build(expense_params)
    if @expense.save
      redirect_to "/trips/#{@trip.id}/expenses", notice: "Expense added successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @expense = @trip.expenses.find(params[:id])
    @expense.destroy
    redirect_to "/trips/#{@trip.id}/expenses", notice: "Expense deleted."
  end

  private

  def set_trip
    @trip = Trip.find(params[:trip_id])
  end

  def expense_params
    params.require(:expense).permit(:description, :amount, :date, :user_id)
  end
end
