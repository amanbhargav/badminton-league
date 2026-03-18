class CreatePlayers < ActiveRecord::Migration[8.0]
  def change
    create_table :players do |t|
      t.string :name, null: false
      t.boolean :active, default: true, null: false
      t.integer :wins_count, default: 0, null: false
      t.integer :losses_count, default: 0, null: false

      t.timestamps
    end

    add_index :players, :name
    add_index :players, :active
  end
end
