json.extract! description, :id, :photo_id, :content, :user_id, :created_at, :updated_at
json.url description_url(description, format: :json)
