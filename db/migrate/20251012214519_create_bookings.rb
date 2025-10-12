class CreateBookings < ActiveRecord::Migration[8.0]
  def change
    create_table :bookings do |t|
      t.references :offer, null: false, foreign_key: true
      t.string :name
      t.string :phone
      t.integer :party_size
      t.string :status

      t.timestamps
    end
  end
end
