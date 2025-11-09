class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :status, default: 'pending'
      t.decimal :total, precision: 10, scale: 2, default: 0.0
      t.string :customer_name
      t.string :customer_email

      t.timestamps
    end
  end
end