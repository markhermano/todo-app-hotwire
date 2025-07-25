class CreateTodos < ActiveRecord::Migration[8.0]
  def change
    create_table :todos do |t|
      t.string :title, null: false
      t.string :description
      t.boolean :completed, default: false

      t.timestamps null: false
    end

    add_index :todos, %i[title completed], unique: true
  end
end
