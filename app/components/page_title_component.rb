# frozen_string_literal: true

class PageTitleComponent < HeadingComponent
  # This component is used to render page or post titles in a Rails application.
  # It inherits from HeadingComponent and creates a level 1 heading (h1).
  #
  # Usage:
  # <%= render SubtitleComponent.new(text: "My Subtitle", css_class: "my-main-title-class") do %>
  #   Additional content here will appended to the text if you've set it.
  # <% end %>
  #
  renders_one :heading, HeadingComponent

  def initialize(text: "", css_class: "", html_options: {})
    super(level: 1, text: text, html_options: { class: css_class.length.positive? ? "title #{css_class}" : "title h1-component" }.merge(html_options))
  end
end
