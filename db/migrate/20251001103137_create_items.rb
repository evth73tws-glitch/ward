class CreateItems < ActiveRecord::Migration[7.2]
  def change
    create_table :items do |t|
      t.string :item_name
      t.text :content
      t.string :image

      t.timestamps
    end
  end
end
