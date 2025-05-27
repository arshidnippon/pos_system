# app/controllers/inventories_controller.rb
class InventoriesController < ApplicationController
    def check
      if request.post?
        qr_data = JSON.parse(params[:qr_data])
        @product = Product.find(qr_data['id'])
        
        respond_to do |format|
          format.turbo_stream do
            render turbo_stream: turbo_stream.update('product-details', partial: 'inventories/product_details', locals: { product: @product })
          end
        end
      end
    end
  
    def update_stock
      @product = Product.find(params[:id])
      if @product.update(stock: params[:stock])
        redirect_to check_inventory_path, notice: 'Stock updated successfully'
      else
        render :check
      end
    end
  end