class CreateProducts < ActiveRecord::Migration[8.1]
  def change
    create_table :products do |t|
      t.string :name, null: false
      t.text :description
      t.decimal :price, precision: 10, scale: 2, null: false
      t.integer :stock, default: 0, null: false
      t.string :sku
      t.boolean :active, default: true

      t.timestamps
    end
    
    add_index :products, :sku, unique: true
    add_index :products, :active
  end
end