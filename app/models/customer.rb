class Customer < ApplicationRecord
    has_many :orders, dependent: :destroy
    has_many :order_items, through: :orders
    has_many :products, through: :order_items

    validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }  
    validates :phone , presence: true, if: :phone_message
    
    def phone_message
        self.sms_opt_in.present?  == true
    end    
end
