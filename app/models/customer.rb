class Customer < ApplicationRecord
    validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }  
    validates :phone , presence: true, if: :phone_message
    
    def phone_message
        self.sms_opt_in.present?  == true
    end    
end
