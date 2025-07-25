class Components::Todos::Form < Components::Base
  include Phlex::Rails::Helpers::TurboFrameTag
  include Phlex::Rails::Helpers::FormWith

  def initialize(todo:)
    @todo = todo
  end

  def view_template
    div(class: "flex items-center gap-4 p-4") do
      turbo_frame_tag "todo_form", class: "w-full" do
        form_with model: @todo, class: "flex flex-col gap-8", data: {
          turbo_frame: "todo_form",
          action: "turbo:submit-end->todos--form-modal#closeOnSuccess"
        } do |f|
          div(class: "form-control") do
            label(class: "label") do
              span(class: "label-text") { "Title" }
            end
            f.text_field :title, type: "text", class: "input input-primary w-full"
          end

          div(class: "form-control") do
            label(class: "label") do
              span(class: "label-text") { "Description" }
            end
            f.text_area :description, class: "textarea textarea-primary w-full"
          end

          f.submit "Create Todo", class: "btn btn-primary w-full rounded-lg btn-xl"
        end
      end
    end
  end
end
