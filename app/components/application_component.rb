# frozen_string_literal: true
class ApplicationComponent < ViewComponent::Base
  # Include Rails' built-in URL helpers
  include Rails.application.routes.url_helpers

  # Include other custom helper modules
  # include ApplicationHelper

  # Define common attributes and / or methods for all sub-components.
  # This can include things like default HTML options, CSS classes, or shared methods.

  # Use `deep_symbolize_keys`
  attr_reader :html_options

  # Initialize with common HTML options.
  def initialize(html_options: {})
    @html_options = html_options.deep_symbolize_keys
    super()
  end

  # Merge and build CSS classes.
  def class_names(*args)
    # ViewComponent's `class_names` helper, convenient for building class strings.
    # e.g., class_names("btn", { "btn--primary" => primary, "btn--disabled" => disabled })
    helpers.class_names(*args)
  end

  # ARIA attributes helper.
  # This method allows you to easily set ARIA attributes for accessibility.
  # e.g. `aria-label` or `aria-describedby`.
  # Usage: aria_attributes(label: "My Label", described_by: "description-id")
  # Returns a hash of ARIA attributes that can be merged into HTML options.
  def aria_attributes(label: nil, described_by: nil)
    attrs = {}
    attrs[:aria_label] = label if label.present?
    attrs[:aria_describedby] = described_by if described_by.present?
    attrs
  end

  # Define a default `content_tag` method if you often wrap content
  # in a specific kind of tag with common attributes.
  # def default_wrapper(&block)
  #   content_tag(:div, class: "component-wrapper", &block)
  # end
end
