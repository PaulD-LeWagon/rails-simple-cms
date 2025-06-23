class CreateContentBlocks < ActiveRecord::Migration[7.2]
  def change
    create_table :content_blocks do |t|
      # page:references automatically adds page_id and an index
      t.references :page, null: false, foreign_key: true

      t.string :name, null: false
      t.text :content
      t.string :block_type, default: 'text'
      t.integer :order, default: 0, null: false # For ordering blocks within a page

      t.timestamps
    end

    # Add a composite index for page_id and name to ensure unique block names per page
    add_index :content_blocks, [:page_id, :name], unique: true
  end
end
