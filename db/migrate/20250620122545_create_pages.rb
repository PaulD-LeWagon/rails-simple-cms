class CreatePages < ActiveRecord::Migration[7.2]
  def change
    create_table :pages do |t|
      t.string :title, null: false
      t.string :slug, null: false, index: { unique: true } # Must be unique
      t.text :body
      t.boolean :published, default: false, null: false
      t.datetime :published_at
      t.integer :parent_id, index: true # For hierarchical pages
      t.integer :order, default: 0, null: false # For ordering pages
      t.string :template_name, default: 'default' # For different view templates per page

      t.timestamps
    end
    # Add a foreign key constraint for parent_id
    add_foreign_key :pages, :pages, column: :parent_id, primary_key: :id, on_delete: :nullify
  end
end
