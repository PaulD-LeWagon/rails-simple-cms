class SeoMeta < ApplicationRecord
  # Associations
  belongs_to :page

  # Validations
  validates :page_id, uniqueness: true # Enforce one-to-one relationship
  validates :meta_title, length: { maximum: 60 }, allow_blank: true
  validates :meta_description, length: { maximum: 160 }, allow_blank: true
  validates :keywords, length: { maximum: 255 }, allow_blank: true
  validates :og_title, length: { maximum: 60 }, allow_blank: true
  validates :og_description, length: { maximum: 160 }, allow_blank: true
  validates :og_image_url, length: { maximum: 255 }, allow_blank: true
  validates :og_image_url, format: { with: URI::DEFAULT_PARSER.make_regexp, message: "Must be a valid URL" }, allow_blank: true
  validates :canonical_url, format: { with: URI::DEFAULT_PARSER.make_regexp, message: "Must be a valid URL" }, allow_blank: true

  # Callbacks
  before_validation :set_defaults

  private

  def set_defaults
    self.meta_title ||= page.title if page.present?
    self.meta_description ||= page.body.truncate(160) if page.present? && meta_description.blank?
  end
end
