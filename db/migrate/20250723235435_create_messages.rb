class CreateMessages < ActiveRecord::Migration[8.0]
  def change
    create_table :messages do |t|
      t.string :title, null: false, default: ''
      t.string :content, null: false, default: ''
      t.references :category, null: false, foreign_key: true
      t.string :links

      t.timestamps
    end
  end
end
