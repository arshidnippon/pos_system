# app/controllers/dashboards_controller.rb
class DashboardsController < ApplicationController
    def index
      @metrics = {
        today_sales: Sale.today.sum(:total),
        weekly_sales: Sale.this_week.sum(:total),
        monthly_sales: Sale.this_month.sum(:total),
        low_stock: Product.low_stock.count,
        expiring_soon: Product.expiring_soon.count
      }
  
      @sales_data = {
        daily: Sale.group_by_day(:created_at, range: 1.week.ago..Time.now).sum(:total),
        weekly: Sale.group_by_week(:created_at, range: 12.weeks.ago..Time.now).sum(:total),
        monthly: Sale.group_by_month(:created_at, range: 12.months.ago..Time.now).sum(:total)
      }
  
      @recent_sales = Sale.includes(:user).order(created_at: :desc).limit(5)
      @low_stock_products = Product.low_stock.limit(5)
    end
  end