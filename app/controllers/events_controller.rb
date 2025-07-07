class EventsController < ApplicationController
  allow_unauthenticated_access only: %i[ index show ]
  before_action :set_event, only: %i[ show destroy ]
  before_action :set_decorator, only: %i[ show ]

  # GET /events or /events.json
  def index
    if params[:user].present? && Current.user.id == params[:user].to_i
      @events = Current.user.events
      @allow_remove = true
    else
      @events = Event.next_events
      @allow_remove = false
    end
  end

  # GET /events/1 or /events/1.json
  def show
  end

  # POST /events or /events.json
  def create
    @event = Event.new(event_params)

    respond_to do |format|
      if @event.save
        format.html { redirect_to @event, notice: "Event was successfully created." }
        format.json { render :show, status: :created, location: @event }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /events/1 or /events/1.json
  def destroy
    @event.destroy!

    respond_to do |format|
      format.html { redirect_to events_path, status: :see_other, notice: "Event was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_event
      @event = Event.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def event_params
      params.expect(event: [ :name, :venue, :start_date, :active, :user_id ]).merge(user: Current.user)
    end

    def set_decorator
      @decorator = EventDecorator.new(@event)
    end
end
