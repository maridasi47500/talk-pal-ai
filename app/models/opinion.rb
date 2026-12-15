class Opinion < ApplicationRecord
  belongs_to :debate_topic
  belongs_to :user
end
