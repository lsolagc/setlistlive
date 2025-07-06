class CreateUsersSongsTable < ActiveRecord::Migration[8.0]
  def change
    create_table :users_songs, id: false do |t|
      t.belongs_to :user, null: false, foreign_key: true
      t.belongs_to :song, null: false, foreign_key: true
    end
  end
end
