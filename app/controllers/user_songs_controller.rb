class UserSongsController < ApplicationController
  def index
    @songs = Current.user.songs
  end

  def new
  end

  def create
    Current.user.songs << Song.find(user_song_params[:song_id])
    if Current.user.save
      redirect_to user_songs_path, notice: "Song added successfully."
    else
      redirect_to new_user_song_path, alert: "Failed to add song: #{Current.user.errors.full_messages.join(', ')}"
    end
  end

  def destroy
    song = Current.user.songs.find(user_song_params[:id])
    if Current.user.songs.destroy(song)
      redirect_to user_songs_path, notice: "Song removed successfully."
    else
      redirect_to user_songs_path, alert: "Failed to remove song: #{Current.user.errors.full_messages.join(', ')}"
    end
  end

  private
    def user_song_params
      params.permit(:song_id, :id).merge(user: Current.user)
    end
end
