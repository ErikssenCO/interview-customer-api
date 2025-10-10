class CreateCustomers < ActiveRecord::Migration[8.0]
  def change
    create_table :customers do |t|
      t.string :name, null: false, limit: 200
      t.string :fiscal_number, null: false, index: { unique: true }
      t.string :address, null: false
      t.string :email, null: false, limit: 100, index: { unique: true }
      t.string :phone, limit: 15
      t.boolean :active, default: true, null: false

      t.timestamps
    end
  end
end
