class CreateDrivers < ActiveRecord::Migration[7.1]
  def change
    create_table :drivers do |t|
      t.string :name, null: false
      t.string :vehicle_id, null: false
      t.string :contact_info

      t.timestamps  # Automatically adds created_at and updated_at
    end
    
    # Add index for faster lookups
    add_index :drivers, :vehicle_id, unique: true
  end
end