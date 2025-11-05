class CreateIncidents < ActiveRecord::Migration[7.1]
  def change
    create_table :incidents do |t|
      t.string :incident_type, null: false
      t.string :severity, null: false, default: 'medium'
      t.decimal :location_lat, precision: 10, scale: 6
      t.decimal :location_lng, precision: 10, scale: 6
      t.string :status, null: false, default: 'reported'
      t.text :description
      t.references :driver, null: false, foreign_key: true

      t.timestamps
    end
    
    # Add indexes for common queries
    add_index :incidents, :severity
    add_index :incidents, :status
    add_index :incidents, :created_at
  end
end