class UserSongsController < ApplicationController
  before_action :get_user

  def index
    @songs = Current.user.songs
  end

  def new
  end

  def create
    song = Song.find(user_song_params[:song_id])
    service = AddSongToUserService.new(user: @user, song:)

    if service.call
      redirect_to user_songs_path, notice: "Song added successfully."
    else
      redirect_to new_user_song_path, alert: "Failed to add song: #{service.errors.join(', ')}"
    end
  end

  def destroy
    song = @user.songs.find(user_song_params[:id])
    service = RemoveSongFromUserService(user: @user, song:)

    if service.call
      redirect_to user_songs_path, notice: "Song removed successfully."
    else
      redirect_to user_songs_path, alert: "Failed to remove song: #{service.errors.join(', ')}"
    end
  end

  private
    def user_song_params
      params.permit(:song_id, :id).merge(user: Current.user)
    end

    def get_user
      @user = Current.user
    end
end
