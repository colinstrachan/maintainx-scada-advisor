class CreateAutomationRecommendations < ActiveRecord::Migration[8.0]
  def change
    create_table :automation_recommendations do |t|
      t.references :asset, null: false, foreign_key: true
      t.string :automation_type
      t.string :title
      t.text :description
      t.text :value_benefit
      t.text :scada_tags
      t.string :maintenance_frequency

      t.timestamps
    end
  end
end
