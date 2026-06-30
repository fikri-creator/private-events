class EventAttendancesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event

  # POST /events/:event_id/attendances
  def create
    unless @event.attendees.include?(current_user)
      @event.attendees << current_user
    end
    redirect_to @event, notice: 'You are now attending this event.'
  end

  # DELETE /events/:event_id/attendances/:id
  def destroy
    attendance = @event.attendances.find_by(attendee_id: current_user.id)
    attendance&.destroy
    redirect_to @event, notice: 'You are no longer attending this event.'
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end
end