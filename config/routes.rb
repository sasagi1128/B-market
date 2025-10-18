# config/routes.rb
Rails.application.routes.draw do
  devise_for :users
  root "pages#home"
  get  "/explore",           to: "pages#explore"
  get  "/onboarding/role",   to: "onboarding#role",   as: :onboarding_role
  patch "/onboarding/role",  to: "onboarding#update", as: :onboarding_role_update
end