# app/models/product.rb
class Product < ApplicationRecord
    before_create :generate_barcode
    after_save :check_stock_levels
  
    def qr_data
      {
        id: id,
        name: name,
        price: price,
        stock: stock,
        expires_at: expires_at
      }.to_json
    end
  
    private
  
    def generate_barcode
      self.barcode = SecureRandom.uuid
    end
  
    def check_stock_levels
      return unless stock_changed?
      
      if stock <= (low_stock_threshold * 0.5)
        AdminMailer.low_stock_email(self).deliver_later
      elsif stock <= (low_stock_threshold * 0.8)
        create_stock_alert_notification
      end
    end
  
    def create_stock_alert_notification
      User.admin.each do |admin|
        StockAlertNotification.with(
          product: self,
          message: "Stock at #{stock} units (threshold: #{low_stock_threshold})"
        ).deliver_later(admin)
      end
    end
  end