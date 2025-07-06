class CreateRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :requests do |t|
      t.references :event, null: false, foreign_key: true
      t.references :song, null: false, foreign_key: true
      t.integer :votes, default: 1, null: false

      t.timestamps
    end
  end
end
