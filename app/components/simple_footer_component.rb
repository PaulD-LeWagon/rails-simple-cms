# frozen_string_literal: true

class SimpleFooterComponent < ApplicationComponent
  def initialize(css_class: "container", html_options: {})
    @css_class = css_class
    @html_options = html_options
    super(html_options: @html_options)
  end
end
