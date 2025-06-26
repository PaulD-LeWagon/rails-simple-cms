# frozen_string_literal: true

class MyTestComponent < ApplicationComponent
  erb_template <<-ERB
    <div <%= html_attributes %>>
      <%= content %>
    </div>
  ERB

  def initialize(css_class: "", html_options: {}, harry: "", devanney: "" )
    super(css_class: css_class, html_options: html_options)

    @harry = harry
    @devanney = devanney
  end

  def html_attributes
    super
  end
end
