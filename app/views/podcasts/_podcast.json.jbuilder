json.extract! podcast, :id, :podcast_cat_id, :title, :subtitle, :content, :pic, :created_at, :updated_at
json.url podcast_url(podcast, format: :json)
