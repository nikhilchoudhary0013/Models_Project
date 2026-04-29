class Customer < ApplicationRecord
    has_many :orders, dependent: :destroy
    has_many :orderitems, through: :orders
    has_many :products, through: :orderitems

    validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }  
    validates :phone , presence: true, if: :phone_message
    
    def phone_message
        self.sms_opt_in.present?  == true
    end    
end
