json.extract! photo, :id, :pic, :title, :created_at, :updated_at
json.url photo_url(photo, format: :json)
