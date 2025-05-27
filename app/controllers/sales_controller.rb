# app/controllers/sales_controller.rb
class SalesController < ApplicationController
  def new
    @sale = Sale.new
    @cart = session[:cart] || {}
  end

  def add_product
    product = Product.find(params[:product_id])
    cart = session[:cart] || {}
    cart[product.id.to_s] ||= { 'quantity' => 0, 'price' => product.price }
    cart[product.id.to_s]['quantity'] += 1
    session[:cart] = cart
    
    respond_to do |format|
      format.turbo_stream do
        render turbo_stream: [
          turbo_stream.update('cart-total', html: cart_total),
          turbo_stream.update('cart-items', partial: 'sales/cart_items', locals: { cart: cart })
        ]
      end
    end
  end

  def checkout
    @sale = Sale.new(
      user: current_user,
      total: calculate_total,
      payment_method: params[:payment_method]
    )

    if @sale.save
      create_sale_items(@sale)
      session[:cart] = {}
      redirect_to sale_path(@sale), notice: 'Sale completed successfully'
    else
      render :new
    end
  end

  private

  def calculate_total
    session[:cart].sum { |_, item| item['quantity'] * item['price'] }
  end

  def create_sale_items(sale)
    session[:cart].each do |product_id, item|
      sale.sale_items.create!(
        product_id: product_id,
        quantity: item['quantity'],
        unit_price: item['price']
      )
      update_product_stock(product_id, item['quantity'])
    end
  end

  def update_product_stock(product_id, quantity)
    product = Product.find(product_id)
    product.update!(stock: product.stock - quantity)
  end
end