class CreateProducts < ActiveRecord::Migration[7.2]
  def change
    create_table :products do |t|
      t.string :name
      t.text :description
      t.decimal :price
      t.integer :stock
      t.integer :low_stock_threshold
      t.string :category
      t.string :barcode
      t.date :expires_at

      t.timestamps
    end
  end
end
