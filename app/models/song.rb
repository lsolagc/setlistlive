class Song < ApplicationRecord
  validates :name, presence: true
  validates :author, presence: true

  has_and_belongs_to_many :users, join_table: :users_songs
end
