class Event < ApplicationRecord
  belongs_to :user

  scope :next_events, -> { where("start_date >= ?", Time.current).order(:start_date) }
end
