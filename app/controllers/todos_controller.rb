class TodosController < ApplicationController
  before_action :require_login
  before_action :set_todo, only: [:show, :edit, :update, :destroy]
  
  def index
    @todos = current_user.todos.order(created_at: :desc)
  end

  def show
  end

  def new
    @todo = current_user.todos.build
  end

  def create
    @todo = current_user.todos.build(todo_params)
    if @todo.save
      flash[:notice] = "TODOが作成されました！"
      redirect_to todos_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @todo.update(todo_params)
      flash[:notice] = "TODOが更新されました"
      redirect_to todos_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @todo.destroy
    flash[:notice] = "TODOが削除されました"
    redirect_to todos_path
  end
  
  private
  
  def set_todo
    @todo = current_user.todos.find(params[:id])
  end
  
  def todo_params
    params.require(:todo).permit(:title, :description, :completed)
  end
end
