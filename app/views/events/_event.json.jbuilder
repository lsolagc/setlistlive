json.extract! event, :id, :name, :venue, :start_date, :active, :user_id, :created_at, :updated_at
json.url event_url(event, format: :json)
