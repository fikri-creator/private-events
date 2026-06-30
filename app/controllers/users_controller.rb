class UsersController < ApplicationController
  before_action :authenticate_user!, only: %i[show]

  def show
    @user = User.find(params[:id])
    @created_events = @user.created_events.order(date: :desc)

    @past_attended     = @user.attended_events.past.order(date: :desc)
    @upcoming_attended = @user.attended_events.upcoming.order(date: :asc)
  end
end