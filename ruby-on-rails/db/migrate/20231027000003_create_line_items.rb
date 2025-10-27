class CreateLineItems < ActiveRecord::Migration[7.0]
  def change
    create_table :line_items do |t|
      t.references :order, foreign_key: true
      t.decimal :price
      t.integer :quantity

      t.timestamps
    end
  end
end
