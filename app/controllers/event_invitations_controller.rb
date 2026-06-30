class EventInvitationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event
  before_action :require_creator

  # POST /events/:event_id/invitations
  def create
    invitee = User.find_by(id: params[:invitee_id])
    if invitee.nil?
      redirect_to @event, alert: 'User not found.' and return
    end

    unless @event.invitees.include?(invitee)
      @event.invitations.create!(invitee: invitee, inviter: current_user)
    end
    redirect_to @event, notice: "#{invitee.email} has been invited."
  end

  # DELETE /events/:event_id/invitations/:id
  def destroy
    invitation = @event.invitations.find_by(invitee_id: params[:id])
    if invitation
      invitation.destroy
      redirect_to @event, notice: 'Invitation removed.'
    else
      redirect_to @event, alert: 'Invitation not found.'
    end
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def require_creator
    return if @event.creator == current_user

    redirect_to events_path, alert: 'Only the creator can invite users.'
  end
end