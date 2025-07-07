class EventDecorator
  def initialize(event)
    @event = event
  end

  def formatted_datetime
    @event.start_date.strftime("%d de %B de %Y, às %H:%M")
  end

  def formatted_title
    "#{@event.name} - #{@event.venue} | Início: #{formatted_datetime}"
  end
end
