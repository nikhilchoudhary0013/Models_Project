class Product < ApplicationRecord
    validates :name , presence: true
    validates :price, numericality:{greater_than: 0 }
    validates :stock_count, numericality:{greater_than_or_equal_to: 0}
    validate :name_message

    def name_message
        errors.add(:name, "is not valid?") if name == "discontinued"
    end
end
