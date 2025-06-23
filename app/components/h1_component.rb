# frozen_string_literal: true

class H1Component < HeadingComponent
  # This component inherits from HeadingComponent and can be used to render titles.
  # It uses the same parameters as HeadingComponent.
  # You can customize it further if needed.

  # The `renders_one` method allows you to use this component in a view with a block.
  # For example, you can use it like this:
  # <%= render TitleComponent.new(level: 1, text: "My Title", css_class: "my-title-class") do %>
  #   Additional content here
  # <% end %>
  renders_one :heading, HeadingComponent

  def initialize(text: "", css_class: "", html_options: {})
    super(level: 1, text: text, html_options: { class: css_class.length.positive? ? css_class : "h1-component" }.merge(html_options))
  end
end
