# app/policies/product_policy.rb
class ProductPolicy < ApplicationPolicy
    def index?
      true
    end
  
    def create?
      admin?
    end
  
    # ... other actions
  end