# app/controllers/api/v1/products_controller.rb
module Api
    module V1
      class ProductsController < ApplicationController
        include Authenticable
  
        before_action :set_product, only: [:show, :update, :destroy]
        before_action :authorize_admin, only: [:create, :update, :destroy]
  
        # GET /api/v1/products
        def index
          @products = Product.all
          render json: ProductSerializer.new(@products)
        end
  
        # POST /api/v1/products
        def create
          @product = Product.new(product_params)
          if @product.save
            render json: ProductSerializer.new(@product), status: :created
          else
            render json: { errors: @product.errors.full_messages }, status: :unprocessable_entity
          end
        end
  
        private
  
        def authorize_admin
          return if current_user.admin?
          render json: { error: 'Admin access required' }, status: :forbidden
        end
  
        # Keep existing set_product and product_params methods
      end
    end
  end