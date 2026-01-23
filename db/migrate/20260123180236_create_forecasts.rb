class CreateForecasts < ActiveRecord::Migration[8.1]
  def change
    create_table :forecasts do |t|
      t.string :address, null: false
      t.double :latitude, null: false
      t.double :longitude, null: false
      t.integer :zip_code, null: false, index: true

      t.timestamps
    end

    add_index :forecasts, [:latitude, :longtiude]
  end
end
