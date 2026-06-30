class AddCreatorToEvents < ActiveRecord::Migration[7.0]
  def change
    add_reference :events, :creator, foreign_key: { to_table: :users }
    add_column :events, :is_private, :boolean, default: false, null: false
  end
end