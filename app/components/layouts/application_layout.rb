class Components::Layouts::ApplicationLayout < Components::Base
  include Phlex::Rails::Layout
  include Phlex::Rails::Helpers::AssetPath

  def initialize(title)
    @title = title
  end

  def view_template
    doctype

    html(lang: "en") do
      head do
        title { "#{@title} | Todo App" }

        meta(name: "viewport", content: "width=device-width,initial-scale=1")
        meta(name: "apple-mobile-web-app-capable", content: "yes")
        meta(name: "mobile-web-app-capable", content: "yes")
        meta(name: "description", content: "A simple todo app built with Phlex and Rails.")

        favicon_link_tag(asset_path('todo.png'))

        csrf_meta_tags
        csp_meta_tag
        yield :head
        stylesheet_link_tag(:app, "data-turbo-track": "reload", nonce: true)

        javascript_importmap_tags
      end

      body(class: "h-screen grid grid-cols-[minmax(350px,15%)_1fr] w-full", data: { theme: "custom" }) do
        aside { render Components::Layouts::Sidebar::Container }
        main(class: "overflow-y-auto py-10") do
          yield
        end
      end
    end
  end
end
