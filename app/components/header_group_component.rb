# frozen_string_literal: true

class HeaderGroupComponent < ApplicationComponent
  def initialize(
    level: 1,
    title: "",
    subtitle: "",
    css_class: "",
    html_options: {}
  )
    @level = level
    @title = title
    @subtitle = subtitle
    super(css_class: "header-group #{css_class}", html_options: html_options)
  end

  def call
    content_tag :hgroup, @html_options do
      concat content_tag("h#{@level}".to_sym, @title, class: "title")
      concat content_tag(:p, @subtitle, class: "subtitle")
    end
  end
end
