json.extract! order, :id, :status, :total, :customer_name, :customer_email, :created_at, :updated_at
json.url order_url(order, format: :json)
