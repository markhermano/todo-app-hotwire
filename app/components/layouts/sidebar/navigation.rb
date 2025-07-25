class Components::Layouts::Sidebar::Navigation < Components::Base
  include Phlex::Rails::Helpers::Routes
  include Phlex::Rails::Helpers::CurrentPage  
  include Phlex::Rails::Helpers::LinkTo

  def view_template
    nav(**@attributes) do
      ul(class: "flex flex-col gap-4") do
        nav_links.each do |link|
          li(class: "hover:cursor-pointer rounded-xl text-center #{li_class(link[:path])}") do
            link_to(
              link[:name],
              link[:path],
              data: { turbo_action: "replace" },
              class: "inline-flex justify-center w-full h-full py-4 rounded-md text-xl"
            )
          end
        end
      end
    end
  end

  private

  def nav_links
    [
      { name: "Home", path: root_path },
      { name: "Todos", path: todos_path }
    ]
  end

  def li_class(path)
    if current_page?(path)
      "bg-yellow-400 text-black"
    else
      "text-gray-300 hover:text-yellow-100 hover:bg-gray-600"
    end
  end
end
