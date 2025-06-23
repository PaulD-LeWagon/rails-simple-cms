class CreateSeoMeta < ActiveRecord::Migration[7.2]
  def change
    create_table :seo_meta do |t|
      # page:references automatically adds page_id and an index, but not unique
      t.references :page, null: false, foreign_key: true, index: { unique: true }

      t.string :meta_title
      t.text :meta_description
      t.string :keywords
      t.string :og_title
      t.text :og_description
      t.string :og_image_url
      t.string :canonical_url
      t.boolean :noindex, default: false, null: false
      t.boolean :nofollow, default: false, null: false

      t.timestamps
    end
  end
end
