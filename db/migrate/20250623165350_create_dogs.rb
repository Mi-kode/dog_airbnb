class CreateDogs < ActiveRecord::Migration[8.0]
  def change
    create_table :dogs do |t|
      t.string :pet_name
      t.references :city, null: false, foreign_key: true

      t.timestamps
    end
  end
end
