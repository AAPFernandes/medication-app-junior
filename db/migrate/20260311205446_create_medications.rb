class CreateMedications < ActiveRecord::Migration[8.1]
  def change
    create_table :medications do |t|
      t.string :name
      t.string :pzn
      t.string :manufacturer
      t.decimal :price
      t.boolean :available

      t.timestamps
    end
  end
end
