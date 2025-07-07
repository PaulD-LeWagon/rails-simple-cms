class Page < ApplicationRecord
  # Associations
  has_rich_text :body
  has_one :seo_meta, dependent: :destroy # If a page is deleted, its seo_meta should be deleted
  has_many :content_blocks, -> { order(:order) }, dependent: :destroy # Order blocks and delete if page is deleted

  # Self-referencing association for parent/child pages
  belongs_to :parent, class_name: "Page", optional: true, foreign_key: "parent_id"
  has_many :children, class_name: "Page", foreign_key: "parent_id", dependent: :nullify

  TEMPLATE_TYPES = %w[default full_width sidebar_left sidebar_right].freeze

  # Validations
  validates :title, presence: true
  validates :slug, presence: true, uniqueness: true, format: {
                     with: /\A[a-z0-9_-]+\z/,
                     message: "Can only contain lowercase letters, numbers, hyphens, and underscores",
                   }
  validates :order, numericality: {
                      only_integer: true,
                      greater_than_or_equal_to: 0,
                    }

  accepts_nested_attributes_for :seo_meta, allow_destroy: true
  accepts_nested_attributes_for :content_blocks, reject_if: :all_blank, allow_destroy: true
  # Ensure that the page has a valid template name
  validates :template_name, presence: true, format: {
                              with: /\A[a-z0-9_-]+\z/,
                              message: "Can only contain lowercase letters, numbers, hyphens, and underscores",
                            }
  validates :body, presence: true, if: -> { template_name == "default" } # Ensure body is present for default template
  validates :published_at, presence: true, if: :published?

  # Default values
  after_initialize do
    self.published ||= false
    self.order ||= 0
    self.template_name ||= "default"
  end

  # Slug generation
  extend FriendlyId
  friendly_id :slug, use: :slugged

  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && title.present? }
  before_validation :set_published_at, if: :published_changed?

  # Scopes
  scope :published, -> { where(published: true).where("published_at <= ?", Time.current).order(:order, :title) }
  scope :draft, -> { where(published: false).order(:order, :title) }
  scope :top_level, -> { where(parent_id: nil) }
  scope :ordered, -> { order(:order, :title) }

  def draft?
    !published? || (published? && published_at.nil?)
  end

  private

  def generate_slug
    self.slug = title.to_s.slugify
  end

  def set_published_at
    if published? && published_at.nil?
      self.published_at = Time.current
    elsif !published?
      self.published_at = nil # Clear published_at if unpublished
    end
  end
end
