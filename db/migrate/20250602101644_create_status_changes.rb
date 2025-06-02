class CreateStatusChanges < ActiveRecord::Migration[8.0]
  def change
    create_table :status_changes do |t|
      t.integer :old_status
      t.integer :new_status

      t.timestamps
    end
  end
end
