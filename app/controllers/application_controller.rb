class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges,
  # import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  # Protect your application with Devise authentication if you've set it up
  # before_action :authenticate_user! # Uncomment once Devise is configured
  # This method will run before every action in every controller
  # that inherits from ApplicationController
  before_action :set_nav_data

  private

  def set_nav_data
    # For simplicity, let's fetch top-level published pages for the main navigation.

    # @published_pages = @pages.published # @pages.select(&:published?)
    # @draft_pages = @pages.draft # @pages.reject(&:published?)

    published_pages = Page.published.top_level.ordered.includes(:children)
    # @draft_pages = Page.draft.map { |page| { text: page.title, href: page_path(page.slug) } },
    @nav_items = {
      admin: [
        { text: "All Pages", href: admin_pages_path },
        { text: "New Page", href: new_admin_page_path },
      ],
      pages: published_pages.map { |page| { text: page.title, href: page_path(page.slug) } },
    }
  end
end
