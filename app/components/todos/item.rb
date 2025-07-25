class Components::Todos::Item < Components::Base
  include Phlex::Rails::Helpers::ContentTag
  include LucideRails::RailsHelper
  include Phlex::Rails::Helpers::DOMID
  include Phlex::Rails::Helpers::ButtonTo
  include Phlex::Rails::Helpers::Routes

  def initialize(todo:, animated: false)
    @todo = todo
    @animated = animated
  end

  def view_template
    li(
      id: dom_id(@todo),
      class: "flex items-center gap-6 w-full bg-[#242526] rounded-xl p-6 fade-in",
      data: @animated ? { controller: "fade-in" } : {}
    ) do
      article(class: "flex flex-col gap-4") do
        input(
          type: "checkbox",
          class: "checkbox checkbox-primary",
          name: @todo.id,
          **(@todo.completed? ? { checked: true } : {})
        )
      end
      article(class: "flex flex-col gap-4 flex-grow") do
        p(class: "text-gray-500 text-sm") { @todo.created_at.strftime("%Y-%b-%d %H:%M") }
        p(class: "text-2xl") { @todo.title }
        p(class: "italic text-gray-300") { @todo.description }
      end
      button_to(
        todo_path(@todo),
        class: "btn btn-error rounded-lg text-white",
        method: :delete,
        form: { data: { "todos--form-modal-target": "delete", turbo_confirm: "Are you sure?" }, class: "inline" },
        class: "btn btn-error rounded-lg text-white"
      ) { lucide_icon("trash-2") }
    end
  end
end
