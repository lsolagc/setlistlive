class Event < ApplicationRecord
  belongs_to :user
  has_many :requests, -> { order(votes: :desc) }, dependent: :destroy, autosave: true

  scope :next_events, -> { where("start_date >= ?", Time.current).order(:start_date) }

  delegate :songs, to: :user, prefix: true
end
