class CreateStores < ActiveRecord::Migration[7.2]
  def change
    create_table :stores do |t|
      t.string :Gadget_name
      t.string :Brand
      t.string :Type
      t.integer :price

      t.timestamps
    end
  end
end
