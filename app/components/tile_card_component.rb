# frozen_string_literal: true

class TileCardComponent < ApplicationComponent
  erb_template <<-ERB

  <a href="<%= home_path %>" class="cta-link">

    <article <%= html_attributes %>>
      <section class="content">
      <% if content.present? %>
        <%= content %>
      <% else %>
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
      <% end %>
      </section>
      <% if @cta_href and @cta_text %>
      <footer class="footer">
        <a role="<%= @cta_role %>" href="<%= @cta_href %>" class="<%= @cta_class %>"><%= @cta_text %></a>
      </footer>
      <% end %>
    </article>
  ERB

  # https :/ / loremflickr.com / 1000 / 500 / London, Paris

  def initialize(
    title: nil,
    subtitle: nil,
    src: "https://loremflickr.com/900/600",
    cta_href: nil,
    cta_class: nil,
    cta_role: "link",
    css_class: "",
    html_options: {})

    styles = not src.length.positive? ? {} : {
      background_image: "url('#{src}')",
      background_size: "cover",
      background_position: "center",
    }
    merge_hashes(html_options, styles)

    super(css_class: "tile card #{css_class}", html_options: html_options)

    @title = title
    @subtitle = subtitle
    @src = src
    @cta_href = cta_href
    @cta_class = "tile-cta-link #{cta_class}"
    @cta_role = cta_role

  end

  def html_attributes
    super
  end

  def merge_hashes(retHash, *args)
    merge_hashes(retHash, *args)
  end
end
