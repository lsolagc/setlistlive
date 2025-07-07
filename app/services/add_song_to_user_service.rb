class AddSongToUserService
  attr_reader :errors

  def initialize(user:, song:)
    @user = user
    @song = song
    @errors = []
  end

  def call
    return false unless @user && @song

    @user.songs << @song

    unless @user.save
      @errors << @user.errors.full_messages
      @errors.flatten!
    end

    @errors.empty?
  end
end
