class AddSongRequestToEventService
  attr_reader :errors, :event

  def initialize(event_id:, song_id:)
    @event = Event.find(event_id)
    @song = Song.find(song_id)
    @errors = []
  end

  def call
    if request_already_exists?
      @request.votes += 1
      @request.save
    else
      @event.requests.build(song: @song)
    end

    unless @event.save
      @errors << @event.errors.full_messages
      @errors.flatten!
    end

    @errors.empty?
  end

  private
    def request_already_exists?
      @request = @event.requests.find_by(song: @song)
    end
end
