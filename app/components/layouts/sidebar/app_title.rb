class Components::Layouts::Sidebar::AppTitle < Components::Base
  include Phlex::Rails::Helpers::ImageTag

  def initialize(title:)
    @title = title
  end

  def view_template
    div(class: "flex items-center gap-4 px-4 py-8", **@attributes) do
      image_tag("todo.png", width: 50, class: "border border-2 rounded-full", alt: "Todo App Logo")
      h1(class: "font-bold text-3xl") { @title }
    end
  end
end
