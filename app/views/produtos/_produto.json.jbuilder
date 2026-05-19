json.extract! produto, :id, :nome, :quantidade, :preco, :created_at, :updated_at

json.categoria do
  json.id produto.categoria.id
  json.nome produto.categoria.nome
end

if produto.fornecedor.present?
  json.fornecedor do
    json.id produto.fornecedor.id
    json.nome produto.fornecedor.nome
    json.cnpj produto.fornecedor.cnpj
  end
else
  json.fornecedor nil
end

json.url produto_url(produto, format: :json)