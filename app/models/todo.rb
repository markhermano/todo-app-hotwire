class Todo < ApplicationRecord
  validates :title, presence: true
  validates :description, presence: true

  after_create_commit -> {
    Turbo::StreamsChannel.broadcast_prepend_to(
      "todos",
      target: "todo_list_items",
      content: ApplicationController.render(
        Components::Todos::Item.new(todo: self, animated: true),
        layout: false
      )
    )
  }

  after_destroy_commit -> {
    Turbo::StreamsChannel.broadcast_remove_to(
      "todos",
      target: "todo_#{self.id}"
    )
  }
end
