class RequestsController < ApplicationController
  allow_unauthenticated_access

  def create
    event_id = params.dig(:request, :event_id)
    song_id = params.dig(:request, :song_id)

    service = AddSongRequestToEventService.new(event_id:, song_id:)
    if service.call
      redirect_to service.event, notice: "Pedido criado com sucesso."
    else
      redirect_to service.event, alert: "Erro ao criar pedido: #{service.errors.join(', ')}"
    end
  end
end
