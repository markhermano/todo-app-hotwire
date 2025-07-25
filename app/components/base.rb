# frozen_string_literal: true

class Components::Base < Phlex::HTML
  # Include any helpers you want to be available across all components

  def initialize(**attributes)
    @attributes = attributes
    @attributes[:class] = merge_classes(root_element_class, @attributes[:class])
  end

  if Rails.env.development?
    def before_template
      comment { "Before #{self.class.name}" }
      super
    end
  end

  private

  def merge_classes(*classes)
    classes.compact.join(" ")
  end

  attr_reader :attributes

  def root_element_class
    nil
  end
end
