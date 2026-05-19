class Categoria < ApplicationRecord
    self.table_name = "categoria"

    has_many :produtos
end
