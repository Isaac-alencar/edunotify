class CreateSubscription < ActiveRecord::Migration[8.0]
  def change
    create_table :subscriptions do |t|
      t.references :profile, null: false, foreign_key: true
      t.references :category, null: false, foreign_key: true

      t.timestamps
    end
  end
end
