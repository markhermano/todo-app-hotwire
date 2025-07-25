class Components::Layouts::Sidebar::Container < Components::Base
  def view_template
    section(class: "bg-[#242526] w-full py-4 px-8 flex flex-col items-center h-full") do
      render Components::Layouts::Sidebar::AppTitle.new(title: "Todo App")
      render Components::Layouts::Sidebar::Navigation.new(class: "w-full")
    end
  end
end
