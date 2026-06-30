class EventsController < ApplicationController
  before_action :authenticate_user!, except: %i[index show]
  before_action :set_event, only: %i[show edit update destroy toggle_visibility]
  before_action :require_creator, only: %i[edit update destroy]

  # GET /events
  def index
    @upcoming_events = Event.upcoming.where(is_private: false).order(date: :asc)
    @past_events     = Event.past.where(is_private: false).order(date: :desc)

    # If signed in, also show private events the user is invited to OR created
    if user_signed_in?
      invited_event_ids = current_user.event_invitations.pluck(:event_id)
      created_event_ids  = current_user.created_events.pluck(:id)

      @upcoming_private_events = Event.upcoming
                                     .where(is_private: true)
                                     .where('creator_id IN (?) OR id IN (?)',
                                            current_user.id, invited_event_ids)
                                     .order(date: :asc)
      @past_private_events = Event.past
                                   .where(is_private: true)
                                   .where('creator_id IN (?) OR id IN (?)',
                                          current_user.id, invited_event_ids)
                                   .order(date: :desc)
    end
  end

  # GET /events/:id
  def show
    # Privacy check for private events
    if @event.is_private? && !can_view_private_event?(@event)
      redirect_to events_path, alert: 'You are not invited to this private event.'
    end
  end

  # GET /events/new
  def new
    @event = current_user.created_events.build
  end

  # POST /events
  def create
    @event = current_user.created_events.build(event_params)
    if @event.save
      redirect_to @event, notice: 'Event was successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /events/:id/edit
  def edit; end

  # PATCH/PUT /events/:id
  def update
    if @event.update(event_params)
      redirect_to @event, notice: 'Event was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /events/:id
  def destroy
    @event.destroy
    redirect_to events_path, notice: 'Event was successfully deleted.'
  end

  # POST /events/:id/toggle_visibility
  def toggle_visibility
    @event.update(is_private: !@event.is_private)
    redirect_to @event, notice: "Event is now #{@event.is_private ? 'private' : 'public'}."
  end

  private

  def set_event
    @event = Event.find(params[:id])
  end

  def require_creator
    return if @event.creator == current_user

    redirect_to events_path, alert: 'Only the creator can perform that action.'
  end

  def can_view_private_event?(event)
    return false unless user_signed_in?

    event.creator == current_user ||
      event.invitees.include?(current_user) ||
      event.attendees.include?(current_user)
  end

  def event_params
    params.require(:event).permit(:name, :description, :date, :location, :is_private)
  end
end