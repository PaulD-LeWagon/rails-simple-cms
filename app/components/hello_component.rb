# frozen_string_literal: true

class HelloComponent < ApplicationComponent
  erb_template <<-ERB
    <h1 <%= html_attributes %>>
      <%= @text %>
      <%= content %>
    </h1>
  ERB

  def initialize(text: "", css_class: "", html_options: {})
    @css_class = css_class
    @text = text
    super(css_class: css_class, html_options: html_options)
  end

  def html_attributes
    super
  end
end
