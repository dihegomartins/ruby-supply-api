class AddFornecedorToProdutos < ActiveRecord::Migration[8.1]
  def change
    add_reference :produtos, :fornecedor, null: true, foreign_key: { to_table: :fornecedores }
  end
end
