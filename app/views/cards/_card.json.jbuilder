json.extract! card, :id, :card_cat_id, :word, :pic, :created_at, :updated_at
json.url card_url(card, format: :json)
