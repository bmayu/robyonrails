class CreateProdutos < ActiveRecord::Migration[8.1]
  def change
    create_table :produtos do |t|
      t.string :nome 
      t.integer :quantidade
      t.float :preco
      
      t.timestamps
    end
  end
end
