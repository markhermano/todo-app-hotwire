class HomeController < ApplicationController
  layout -> { Components::Layouts::ApplicationLayout.new("Home") }

  def index
    render Views::Home::Index.new
  end
end
