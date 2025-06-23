# frozen_string_literal: true

class HeadingComponent < ApplicationComponent
  # This component is used to render headings in a Rails application.
  # It allows you to specify the heading level, text, and HTML options.
  #
  # Usage:
  # <%= render HeadingComponent.new(level: 2, text: "My Heading", html_options: { class: "my-heading-class" }) do %>
  #   Additional content here will be appended to the text if you've set it.
  # <% end %>
  #
  def initialize(level: 1, text: "", html_options: {})
    @level = level
    @text = text
    @html_options = html_options.is_a?(Hash) ? html_options : {}
    super(html_options: @html_options)
  end

  def call
    content_tag("h#{@level}", "#{@text} #{content}", html_attributes)
  end

  private

  def html_attributes
    default_classes = "heading-component dubhannaigh"
    combined_classes = [default_classes, @html_options[:class]].compact.join(" ")
    base_attributes = { class: combined_classes }
    @html_options.deep_merge(base_attributes)
  end
end
