class Components::Todos::List < Components::Base
  def initialize(todos:)
    @todos = todos
  end

  def view_template
    ul(id: "todo_list_items", class: "flex flex-col gap-4 w-full") do
      @todos.each do |todo|
        render Components::Todos::Item.new(todo:)
      end
    end
  end
end
