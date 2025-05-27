# app/controllers/products_controller.rb
class ProductsController < ApplicationController
  before_action :set_product, only: [:show, :edit, :update, :destroy, :qr_code]
  after_action :verify_authorized, except: :index

  def qr_code
    authorize @product
    qr = RQRCode::QRCode.new(@product.qr_data).as_png(
      size: 300,
      border_modules: 4,
      module_px_size: 6
    )
    send_data qr.to_s, type: 'image/png', disposition: 'inline'
  end

  private

  def set_product
    @product = Product.find(params[:id])
  end

  def product_params
    params.require(:product).permit(:name, :description, :price, :stock, :low_stock_threshold, :category, :expires_at)
  end
end