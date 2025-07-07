class Admin::PagesController < ApplicationController
  def index
    @pages = Page.order(:order)
  end

  def show
    @page = Page.published.find_by!(slug: params[:slug])
    @seo_meta = @page.seo_meta || SeoMeta.new

    # Optionally fetch specific content blocks if your template expects them
    # @main_content_block = @page.content_blocks.find_by(name: 'main_content')
    # @sidebar_block = @page.content_blocks.find_by(name: 'sidebar')

  rescue ActiveRecord::RecordNotFound
    render file: Rails.root.join("public", "404.html"), status: :not_found, layout: false
  end

  def new
    @page = Page.new
    @page.build_seo_meta # Build associated seo_meta for the form
  end

  def create
    @page = Page.new(page_params)
    if @page.save
      redirect_to @page, notice: "Page was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @page = Page.find_by(slug: params[:slug])
    @page.build_seo_meta unless @page.seo_meta # Build if it doesn't exist
    # raise
    if @page.nil?
      raise
      redirect_to admin_pages_path, alert: "404: Page not found"
    end
  end

  def update
    @page = Page.find_by(slug: params[:slug])
    if @page.nil?
      redirect_to admin_pages_path, alert: "404: Page not found"
    elsif @page.update(page_params)
      redirect_to @page, notice: "Page updated successfully"
    else
      render :edit
    end
  end

  def destroy
    @page = Page.find_by(slug: params[:slug])
    if @page.nil?
      redirect_to admin_pages_path, alert: "Page not found"
    else
      @page.destroy
      redirect_to admin_pages_path, notice: "Page deleted successfully"
    end
  end

  private

  def page_params
    params.require(:page).permit(
      # Ensure the page has all necessary attributes for creation and update
      # Including SEO meta and content blocks
      :id, # Important for update to identify the existing record
      :title,
      :slug, # Important for update to identify the existing record
      :body,
      :published,
      :parent_id,
      :order,
      :template_name,
      seo_meta_attributes: [
        :id, # Important for update to identify the existing record
        :page_id, # Ensure the SEO meta is associated with the page
        # Attributes for SEO meta
        :meta_title,
        :meta_description,
        :keywords,
        :og_title,
        :og_description,
        :og_image_url,
        :canonical_url,
        :noindex,
        :nofollow,
      ],
      content_blocks_attributes: [
        :id, # Important for update/destroy
        :page_id, # Ensure the content block is associated with the page
        # Attributes for content blocks
        :name,
        :content,
        :block_type,
        :order,
        :_destroy, # Important for allowing removal of blocks
      ],
    )
  end

  # def content_block_params
  #   params.require(:content_block).permit(:name, :content, :block_type, :order, :page_id)
  # end

  def set_page
    @page = Page.find_by(slug: params[:slug])
    if @page.nil?
      redirect_to admin_pages_path, alert: "Page not found"
    end
  end

  # def set_content_block
  #   @content_block = ContentBlock.find_by(id: params[:id])
  #   if @content_block.nil?
  #     redirect_to admin_pages_path, alert: "Content block not found"
  #   end
  # end

  # def authorize_user!
  #   unless user_signed_in? && current_user.admin?
  #     redirect_to root_path, alert: "You are not authorized to perform this action."
  #   end
  # end

  before_action :set_page, only: [:show, :edit, :update, :destroy]

  # before_action :set_content_block, only: [:edit, :update, :destroy]
  # before_action :authorize_user!, except: [:index, :show]
end
