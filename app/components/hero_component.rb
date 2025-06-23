# frozen_string_literal: true

class HeroComponent < ApplicationComponent
  renders_one :logo, LogoComponent
  renders_one :title, HeroTitleComponent
  renders_one :subtitle, HeroSubtitleComponent

  def initialize(css_class: "hero-component", html_options: {})
    @css_class = css_class
    @html_options = html_options.is_a?(Hash) ? html_options : {}
    super(html_options: @html_options)
  end
end
