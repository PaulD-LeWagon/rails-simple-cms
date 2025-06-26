# frozen_string_literal: true

class CardComponent < ApplicationComponent
  erb_template <<-ERB
    <article <%= html_attributes %>>
      <header class="header">
        <hgroup>
          <% if @title %>
            <h3 class="title">
              <%= @title %>
            </h3>
          <% end %>
          <% if @subtitle %>
          <p class="subtitle"><%= @subtitle %></p>
          <% end %>
        </hgroup>
      </header>
      <section class="content">
        <%= content %>
      </section>
      <% if @cta_href and @cta_text %>
      <footer class="footer">
        <a role="<%= @cta_role %>" href="<%= @cta_href %>" class="<%= @cta_class %>"><%= @cta_text %></a>
      </footer>
      <% end %>
    </article>
  ERB

  # https :/ / loremflickr.com / 1000 / 500 / London, Paris

  def initialize(title: nil, subtitle: nil, src: "https://loremflickr.com/1000/500/London,Paris", cta_href: nil, cta_text: nil, cta_class: "card-cta-link", cta_role: "link", css_class: "", html_options: {})
    if html_options.key?(:class)
      html_options[:class] << " card card-bg-image"
    else
      html_options[:class] = "card card-bg-image"
    end
    html_options[:style] ||= {
      background_image: "url('#{src}')",
      background_size: "cover",
      background_position: "center",
    }
    super(css_class: css_class, html_options: html_options)
    @title = title
    @subtitle = subtitle
    @src = src
    @cta_href = cta_href
    @cta_text = cta_text
    @cta_class = cta_class
    @cta_role = cta_role
  end

  def html_attributes
    super
  end
end
