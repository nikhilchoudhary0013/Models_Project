class Login
    include ActiveModel::Model
    include ActiveModel::Attributes
    include ActiveModel::Validations

    attribute :email, :string
    attribute :full_name, :string
    attribute :address, :string
    attribute :promo_code, :string
    attribute :agree_to_terms, :boolean, default: false
    
    validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
    validates :full_name, presence: true, length: { minimum: 2 }
    validates :address, presence: true
    validates :agree_to_terms, acceptance: true
    validate :error_messages

    def subtotal(order_items)
      order_items.sum do |item|
        item[:price] * item[:quantity]
      end
    end

    def discount_amount(order_items)
      return 0 if promo_code.blank?

      valid_codes = ["NIK00", "WELCOME", "HELLO13"]
      return 0 unless valid_codes.include?(promo_code)

      subtotal(order_items) * 0.10
    end



    def error_messages
        return if promo_code.blank?

        valid_codes = ["NIK00", "WELCOME", "HELLO13"]

        unless valid_codes.include?(promo_code)
           errors.add(:promo_code, "is not a valid promo code")
        end
    end            
end  
