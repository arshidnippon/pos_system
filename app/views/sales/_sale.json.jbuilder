json.extract! sale, :id, :total, :payment_method, :created_at, :updated_at
json.url sale_url(sale, format: :json)
