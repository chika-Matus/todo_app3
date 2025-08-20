class HomeController < ApplicationController
  def index
    if logged_in?
      @todos = current_user.todos.order(created_at: :desc).limit(5)
    end
  end
end
