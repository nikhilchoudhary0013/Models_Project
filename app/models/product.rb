class Product < ApplicationRecord
    has_many :orderitems
    has_one :inventorylog
    belongs_to :category
    has_many :orders, through: :order_items

    scope :low_stock, -> { where("stock_count < ?",5) }
    scope :by_category, ->(id) { where(category_id: id) }
    
    validates :name , presence: true
    validates :price, numericality:{greater_than: 0 }
    validates :stock_count, numericality:{greater_than_or_equal_to: 0}
    validate :name_message
    before_validation :sku_error
    before_save :price_updates
    after_update :stock_updates
    before_destroy :delete_product
    after_commit :show_message

    def name_message
        errors.add(:name, "is not valid?") if name == "discontinued"
    end

    def sku_error
        if sku.blank?
            self.sku = "PRD#{SecureRandom.alphanumeric(4)}"
        end
    end 
    
    def price_updates
        if price_changed?
            puts "price changed from #{price_was} to #{price}"
        end
    end   
    
    def stock_updates
        if saved_change_to_stock_count?
            Rails.logger.info("stock_count changed from #{stock_count_previously_was - stock_count} ")
        end
    end 
    
    def delete_product
        if stock_count > 0
            errors.add :stock_count, message: "is greater_then 0"
            throw :abort
        end
    end    
    
    def show_message
        Rails.logger.info("Timing difference matter")
    end    

end
