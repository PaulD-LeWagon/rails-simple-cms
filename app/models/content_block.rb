class ContentBlock < ApplicationRecord
  # Associations
  belongs_to :page
  has_rich_text :content

  TYPES = %w[text image video hero cta].freeze

  # Validations
  validates :name, presence: true
  # Ensures that for a given page, the block name is unique
  validates :name, uniqueness: { scope: :page_id, message: "Must be unique for this page" }
  validates :order, numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :block_type, presence: true, inclusion: { in: TYPES, message: "Must be a valid type: #{TYPES.join(", ")}" }

  # Callbacks
  before_validation :set_defaults

  private

  def set_defaults
    self.order ||= page.content_blocks.maximum(:order).to_i + 1 if page.present?
  end
end
