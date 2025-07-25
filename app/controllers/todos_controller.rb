class TodosController < ApplicationController
  layout -> { Components::Layouts::ApplicationLayout.new("Todos") }

  def index
    render Views::Todos::Index.new(todos: Todo.all.order(created_at: :desc) )
  end

  def create
    @todo = Todo.new(todo_params)
    
    if @todo.save
      respond_to do |format|
        if Todo.all.size > 1
          render_todo_item(format, @todo)
        else
          render_todo_index(format)
        end
      end
    else
      render Components::Todos::Form.new(todo: @todo), status: :unprocessable_entity
    end
  end

  def destroy
    @todo = Todo.find(params[:id])
    @todo.destroy

    respond_to do |format|
      if Todo.all.size.zero?
        render_todo_index(format)
      else
        format.turbo_stream do
          render turbo_stream: turbo_stream.remove(view_context.dom_id(@todo))
        end
      end
    end
  end

  private

  def todo_params
    params.require(:todo).permit(:title, :description)
  end

  def render_todo_index(format)
    format.turbo_stream do
      render turbo_stream: turbo_stream.replace(
        "todo_index",
        Views::Todos::Index.new(todos: Todo.all.order(created_at: :desc ))
      )
    end
  end

  def render_todo_item(format, todo)
    format.turbo_stream do
      render turbo_stream: turbo_stream.prepend(
        "todo_list_items",
        Components::Todos::Item.new(todo:, animated: true)
      )
    end
  end
end
