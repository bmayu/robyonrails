class Produto < ApplicationRecord
    validates :nome, :quantidade, :preco, presence: true
end
