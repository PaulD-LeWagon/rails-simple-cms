class ContentBlock < ApplicationRecord
  # Associations
  belongs_to :page

  # Validations
  validates :name, presence: true
  # Ensures that for a given page, the block name is unique
  validates :name, uniqueness: { scope: :page_id, message: "Must be unique for this page" }
  validates :order, numericality: { only_integer: true, greater_than_or_equal_to: 0 }

  # validates :block_type, presence: true, inclusion: { in: %w[text image video], message: "Must be one of: text, image, video" }
  # validates :content, presence: true, if: -> { block_type == 'text' }
  # validates :content, presence: true, if: -> { block_type == 'image' }
  # validates :content, presence: true, if: -> { block_type == 'video' }

  # Callbacks
  before_validation :set_defaults

  private

  def set_defaults
    self.order ||= page.content_blocks.maximum(:order).to_i + 1 if page.present?
  end
end
