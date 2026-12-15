json.extract! opinion_comment, :id, :opinion_id, :content, :created_at, :updated_at
json.url opinion_comment_url(opinion_comment, format: :json)
