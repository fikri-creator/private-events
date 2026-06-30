class CreateEventInvitations < ActiveRecord::Migration[7.0]
  def change
    create_table :event_invitations do |t|
      t.references :event,   null: false, foreign_key: true
      t.references :invitee, null: false, foreign_key: { to_table: :users }
      t.references :inviter, null: true,  foreign_key: { to_table: :users }

      t.timestamps
    end

    add_index :event_invitations, %i[event_id invitee_id], unique: true
  end
end