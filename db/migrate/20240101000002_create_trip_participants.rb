class CreateTripParticipants < ActiveRecord::Migration[7.1]
  def change
    create_table :trip_participants do |t|
      t.references :trip, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.timestamps
    end
 
    add_index :trip_participants, [:trip_id, :user_id], unique: true
  end
end