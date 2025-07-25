class Views::Home::Index < Views::Base
  include Phlex::Rails::Helpers::ImageTag

  def view_template
    section(class: "grid place-items-center p-10 h-full") do
      div(class: "flex flex-col items-center gap-3") do
        image_tag("todo.svg", width: 350, alt: "Todo Grphic")
        h1(class: "text-white text-[2.5rem] font-bold text-center") do
          "Welcome to your Todo App 👋"
        end
        span(class: "text-gray-400 text-xl") do
          "Get started by creating a new todo."
        end
      end
    end
  end
end
