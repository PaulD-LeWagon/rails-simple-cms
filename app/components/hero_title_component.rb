# frozen_string_literal: true

class HeroTitleComponent < HeadingComponent
  # This component is used to render hero titles in a Rails application.
  # It inherits from HeadingComponent and creates a level nth heading h(nth).
  #
  # Usage:
  # <%= render HeroTitleComponent.new(level: x, text: "My Hero Title", css_class: "my-custom-hero-title-class") do %>
  #   Additional content here will appended to the text if you've set it.
  # <% end %>
  #
  renders_one :hero_title, HeadingComponent

  def initialize(level: 1, text: "", css_class: "", html_options: {})
    super(level: level, text: text, html_options: { class: css_class.length.positive? ? "hero-title #{css_class}" : "hero-title" }.merge(html_options))
  end
end
