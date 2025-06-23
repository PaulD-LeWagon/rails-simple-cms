# frozen_string_literal: true

class PageSubtitleComponent < HeadingComponent
  # This component is used to render maain page subtitles in a Rails application.
  # It inherits from HeadingComponent creates level 2 headings (h2).
  #
  # Usage:
  # <%= render SubtitleComponent.new(text: "My Subtitle", css_class: "my-subtitle-class") do %>
  #   Additional content here will be appended to the text if you've set it.
  #   <%# This is optional, you can use it to add more content to the subtitle %>
  # <% end %>
  #
  renders_one :heading, HeadingComponent

  def initialize(text: "", css_class: "", html_options: {})
    super(level: 2, text: text, html_options: { class: css_class.length.positive? ? "subtitle #{css_class}" : "subtitle h2-component" }.merge(html_options))
  end
end
