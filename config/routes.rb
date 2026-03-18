Rails.application.routes.draw do
  root "leaderboard#index"

  resources :players
  resources :matches

  get "/leaderboard", to: "leaderboard#index"
end
