# app/serializers/user_serializer.rb
class UserSerializer
    include JSONAPI::Serializer
  
    attributes :id, :email, :role, :created_at
  end
  
  # app/serializers/product_serializer.rb
  class ProductSerializer
    include JSONAPI::Serializer
  
    attributes :id, :name, :price, :stock, :created_at
  end