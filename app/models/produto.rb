class Produto < ApplicationRecord
    belongs_to :categoria, class_name: "Categoria", foreign_key: "categoria_id" 
    belongs_to :fornecedor, optional: true

    validates :nome, presence: true 
    validates :quantidade, numericality: { greater_than_or_equal_to: 0 }
end
