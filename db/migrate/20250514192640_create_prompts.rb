class CreatePrompts < ActiveRecord::Migration[7.2]
  def change
    create_table :prompts do |t|
      t.text :question
      t.text :answer

      t.timestamps
    end
  end
end
