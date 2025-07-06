class RequestsController < ApplicationController
  allow_unauthenticated_access

  def create
    @event = Event.find(params.dig(:request, :event_id))
    @song = Song.find(params.dig(:request, :song_id))
    @request = Request.new(event: @event, song: @song)

    respond_to do |format|
      if @request.save
        format.html { redirect_to @event, notice: "Pedido criado com sucesso." }
        format.json { render :show, status: :created, location: @request }
      else
        format.html { redirect_to @event, alert: "Erro ao criar pedido." }
        format.json { render json: @request.errors, status: :unprocessable_entity }
      end
    end
  end
end
