class RemoveSongFromUserService
  attr_reader :errors

  def initialize(user:, song:)
    @user = user
    @song = song
    @errors = []
  end

  def call
    return false unless @user && @song

    if @user.songs.destroy(@song)
      @user.save
      true
    else
      @errors << "Failed to remove song from user."
      false
    end
  end
end
