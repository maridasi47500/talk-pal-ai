Rails.application.routes.draw do
  resources :roleplay_tasks
  resources :roleplays
  resources :roleplay_cats
  resources :podcasts
  resources :podcast_cats
  resources :character_prompts
  resources :masterpieces
  resources :characters do
    member do
      get "askme"
    end
  end
  resources :opinion_comments
  resources :opinions
  resources :debate_topics
  resources :cards
  resources :card_cats
  resources :comments
  resources :descriptions
  resources :photos
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Defines the root path route ("/")
  root "cards#index"
end
