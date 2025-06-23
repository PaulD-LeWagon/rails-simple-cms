# frozen_string_literal: true

class HeroSubtitleComponent < HeadingComponent
  # This component is used to render hero subtitles in a Rails application.
  # It inherits from HeadingComponent and creates a level nth heading h(nth).
  #
  # Usage:
  # <%= render HeroSubtitleComponent.new(level: x, text: "My Hero Subtitle", css_class: "my-custom-hero-subtitle-class") do %>
  #   Additional content here will appended to the text if you've set it.
  # <% end %>
  #
  renders_one :hero_subtitle, HeadingComponent

  def initialize(level: 2, text: "", css_class: "", html_options: {})
    super(level: level, text: text, html_options: { class: css_class.length.positive? ? "hero-subtitle #{css_class}" : "hero-subtitle" }.merge(html_options))
  end
end
