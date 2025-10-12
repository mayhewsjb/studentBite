class CreateOffers < ActiveRecord::Migration[8.0]
  def change
    create_table :offers do |t|
      t.references :restaurant, null: false, foreign_key: true
      t.datetime :starts_at
      t.datetime :ends_at
      t.integer :capacity
      t.string :menu_title
      t.text :menu_description
      t.string :status
      t.integer :price_cents

      t.timestamps
    end
  end
end
