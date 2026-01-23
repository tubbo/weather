class CreateForecasts < ActiveRecord::Migration[8.1]
  def change
    create_table :forecasts do |t|
      t.string :address, null: false
      t.float :latitude, null: false
      t.float :longitude, null: false
      t.integer :zip_code, null: false, index: true

      t.timestamps
    end

    add_index :forecasts, [ :latitude, :longitude ]
  end
end
