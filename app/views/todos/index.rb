class Views::Todos::Index < Views::Base
  include Phlex::Rails::Helpers::TurboFrameTag
  include Phlex::Rails::Helpers::ImageTag
  include Phlex::Rails::Helpers::TurboStreamFrom

  def initialize(todos: nil)
    @todos = todos
  end

  def view_template
    turbo_stream_from("todos")

    turbo_frame_tag(
      "todo_index",
      class: "flex flex-col items-center gap-10 py-8 px-32 h-full",
      data: { controller: "todos--form-modal" }
    ) do
      if @todos.present?
        existing_todos
      else
        empty_todos
      end

      dialog_component
    end
  end

  private

  def dialog_component
    dialog(class: "modal", data: { "todos--form-modal-target": "dialog" }) do
      div(class: "modal-box") do
        h3(class: "font-bold text-2xl mb-4") { "Create a New Todo" }

        render Components::Todos::Form.new(todo: Todo.new)

        button(
          class: "btn btn-circle btn-ghost absolute right-2 top-2",
          data: { action: "todos--form-modal#close" }
        ) { "✕" }
      end
      form(method: "dialog", class: "modal-backdrop") do
        button { "close" }
      end
    end
  end

  def empty_todos
    section(class: "flex flex-col items-center gap-8 justify-center h-full") do
      image_tag("empty.svg", width: 350, alt: "Empty todo list")
      h1(class: "font-bold text-3xl") { "You have not created your Todos yet!" }
      button(
        class: "btn btn-primary rounded-xl text-2xl p-6",
        data: { action: "todos--form-modal#open" }
      ) do
        "Create Your First Todo"
      end
    end
  end

  def existing_todos
    section(class: "flex justify-between items-center w-full") do
      article(class: "font-bold flex flex-col items-center justify-center w-[6rem] h-[6rem] bg-gray-800 rounded-xl") do
        p(class: "text-lg") { Time.now.strftime("%B") }
        p(class: "text-3xl") { Time.now.strftime("%d") }
      end
      h1(class: "font-bold text-[3rem]") { "What's the plan today?" }
      button(
        class: "btn btn-primary rounded-xl btn-lg",
        data: { action: "todos--form-modal#open" }
      ) do
        "Create +"
      end
    end

    render Components::Todos::List.new(todos: @todos)
  end
end
