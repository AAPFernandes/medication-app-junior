class CreateContraindicationRules < ActiveRecord::Migration[8.1]
  def change
    create_table :contraindication_rules do |t|
      t.string :keyword
      t.integer :min_age
      t.string :gender
      t.string :result_label

      t.timestamps
    end
  end
end
