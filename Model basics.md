**Q.1 Generate both models with the correct column types and run the migrations.**
```
bin/rails g model Product name:string price:decimal stock_count:integer active:boolean
```
```
bin/rails g model Category name:string description:text
```
**Q.2 In the Rails console, create three products using three different approaches. Observe what happens when required data is missing.**
```
Product.create(name:"T-shirt ",price:500,stock_count:5,active:true)
```
```
product = Product.new(name:"shirt",price:1200,stock_count:5,active:true)
product.save
```
```
Product.create!(name:"pants ",price:900,stock_count:5,active:true)
```
**Q.3 Retrieve all products, find one by its id, and look up a specific product by name.**
```
 Product.find(2)
```
```
Product.find_by(name:"shirt")
```
**Q.4 Change the price of one product using two different update techniques, then permanently remove another product from the database.**
```
f = Product.find(1)
 f.price = 700
  f.save
```
```
f.update(price:800)
```

## Migration
**Q.1 Add a sku column to products that cannot be null and must be unique. Add a featured boolean column with a sensible default.**

```
 bin/rails g migration AddSkuToProducts sku:string:uniq
```
```
bin/rails g migration AddFeaturedToProduct featured:boolean
```
**Q.2 Create an InventoryLog model that tracks which product changed, by how much, why, and when. Add a database-level index on the product reference.**
```
bin/rails g migration AddSkuToProducts sku:string:uniq
```
**Q.3 Write a separate migration — no model class — that fills in a generated SKU value for every existing product row.**
```
bin/rails g migration Skuvalue
```
**Q.3 Roll back the InventoryLog migration, then re-apply it. Verify the final state with the migrate status command.**
```
bin/rails db:migrate:down VERSION=20260421102302
```
```
bin/rails db:migrate:up VERSION=20260421102302
```
**Q.4 Add a database-level constraint that prevents a product's price from being stored as zero or negative.**
```
class Product < ApplicationRecord
    validates :price, numericality:{greater_than: 0 }
end
```

## Validation

**Q1.Validate Product name (must exist, length between 2 and 100 characters), price (must exist and be greater than zero), stock_count (whole number, cannot be negative), and sku (must exist and be unique regardless of case).**
```
class Product < ApplicationRecord
    validates :name , presence: true, length:{ in: 2..100}
    validates :price, numericality:{greater_than: 0 }
    validates :stock_count, numericality:{greater_than_or_equal_to: 0}
end
```
**Q2.Create a Customer model with email, first_name, last_name, phone, and sms_opt_in. Validate email presence, uniqueness, and correct format.**

```
bin/rails g model Customer email:string first_name:string last_name:string phone:integer sms_opt_in:text
```
```
class Customer < ApplicationRecord
    validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end
```
**Q.3Write a custom validation method on Product that rejects any name containing the word 'discontinued'.**
```
class Product < ApplicationRecord
    validates :name , presence: true, length:{ in: 2..100}
    validates :price, numericality:{greater_than: 0 }
    validates :stock_count, numericality:{greater_than_or_equal_to: 0}
    validate :name_message

    def name_message
        errors.add(:name, "is not valid?") if name == "discontinued"
    end
end
```
**Q.4 Make phone required on Customer, but only when sms_opt_in is true.**
```
class Customer < ApplicationRecord
    validates :email, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }  
    validates :phone , presence: true, if: :phone_message
    
    def phone_message
        self.sms_opt_in.present?  == true
    end    
end
```
**Q.5In the console, try saving records that violate each rule and inspect the resulting error messages.**
```
c3 = Customer.create(email:"hello@gg1234.com",first_name:"nikhil",last_name:"choudhary", sms_opt_in: 9809)
=> #<Customer:0x000074f53a0d9748 id: nil, email: "[FILTERED]", first_name: "nikhil", last_name: "choudhary", phone: nil, sms_opt_in: "9809", created_at: nil, updated_at: nil>
c3.valid?
false
c3.errors.full_messages
["Phone can't be blank"]
```

## Callbacks:-

**Q.1 Before a new product is validated, automatically generate a SKU in the format PRD-XXXXXX if none was provided.**
```
class Product < ApplicationRecord
    validates :name , presence: true
    before_validation :sku_error

    def sku_error
        if sku.blank?
            self.sku = "PRD#{SecureRandom.alphanumeric(4)}"
        end
    end        
end
```

**Q.2 Before any save, detect whether the price has changed and if so, write a PriceHistory record capturing the old and new values.**
```
class Product < ApplicationRecord
    before_save :price_updates
    
    def price_updates
        if price_changed?
            Rails.logger.info("price changed from #{price_was} to #{price}")
        end
    end        
end
```
**Q.3 After a successful update, detect whether stock_count changed and write an InventoryLog recording the difference.**
```
class Product < ApplicationRecord
    validates :name , presence: true
    after_update :stock_updates
    
    def stock_updates
        if saved_change_to_stock_count?
            Rails.logger.info("stock_count changed from #{stock_count_previously_was - stock_count} ")
        end
    end        

end
```
**Q.4 Prevent a product from being deleted if it still has stock. The deletion should be blocked and the reason should be accessible through the errors object.**
```
class Product < ApplicationRecord

    before_destroy :delete_product

    def delete_product
        if stock_count > 0
            errors.add :stock_count, message: "is greater_then 0"
            throw :abort
        end
    end        

end
```
**Q.5 Add a callback that fires after the database transaction is fully committed (not just after save). Stub it with a log message and write a comment explaining why the timing difference matters.**
```
class Product < ApplicationRecord
    after_commit :show_message  
    
    def show_message
        Rails.logger.info("Timing difference matter")
    end    

end
```
## Association

**Q.1 Set up the full order chain: Customer → Order → OrderItem → Product. Add the correct belongs_to and has_many declarations and ensure foreign key columns and indexes exist in the database.**
```
 rails g migration AddCustomerRefToOrder customer:references
```
``` 
 rails g migration AddOrderRefToOrderItem order:references
```
```
 rails g migration AddProductRefToOrderItem product:references
```
```
rails db:migrate
```
**Q.2 Associate Product with Category (a product must have a category) and add a one-to-one relationship between Product and Inventory.**
```
bin/rails g migration AddProductRefToInventoryLog product:references
```
```
bin/rails g migration AddCategoryRefToProduct category:references
```
```
class Product < ApplicationRecord
    has_one :inventorylog
end    
```    
```
class InventoryLog < ApplicationRecord
  belongs_to :Product
end
```
**Q.3 Set up a shortcut so you can call customer.products and get back all products that customer has ever ordered, without writing any SQL.**
```
class Customer < ApplicationRecord
    has_many :orders, dependent: :destroy
    has_many :orderitems, through: :orders
    has_many :products, through: :orderitems
end
```
**Q.4 Configure orders so that deleting an order automatically removes its line items. Test what happens when you try to delete a customer who has existing orders.**
```
class Customer < ApplicationRecord
    has_many :orders, dependent: :destroy
end
```
**Q.5 Use the association's build method to add a line item to an order without saving immediately. Explain in a comment what separates build from create in this context.**
```
order = Order.find(2)

item = order.orderitem.build(name:)
```

## Interface

**Q.1 Add a low_stock scope to Product (fewer than 5 units) and a by_category(id) scope. Verify they can be chained together.**
```
class Product < ApplicationRecord

    scope :low_stock, -> { where("stock_count < ?",5) }
    scope :by_category, ->(id) { where(category_id: id) }
end
```

**Q.2 Write a query that returns the 20 largest orders from the past 30 days, most expensive first.**

```
Product.where("created_at > ?", 30.days.ago).order(created_at: :desc).limit(20)
```

**Q.3 Write a single query that returns each category along with its product count and average product price.**

```
models-project(dev):042> Category.joins(:product).group("categories.name").count
```
**Q.4 Find the top 10 customers ranked by their total spend across all orders. The result should be Customer records, not raw ids or numbers.**

```
models-project(dev):046> Customer.joins(:orders).group("customers.first_name").limit(10).count
```

## Active Model

**Q.1 Define the form with these attributes: email, full_name, address, promo_code, and agree_to_terms (boolean, defaults to false).**

```
class Login
    include ActiveModel::Model
    include ActiveModel::Attributes
    include ActiveModel::Validations

    attributes :email, :string
    attributes :full_name, :string
    attributes :address, :string
    attributes :promo_code, :string
    attributes :agree_to_terms, :boolean, :default: false
end
```
**Q.2 Add validations for each field. email must be present and correctly formatted. full_name must be at least 2 characters. agree_to_terms must be accepted.**

```
class Login
    include ActiveModel::Model
    include ActiveModel::Attributes
    include ActiveModel::Validations
    
    validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
    validates :full_name, presence: true, length: { minimum: 2 }
    validates :address, presence: true
    validates :agree_to_terms, acceptance: true
end
```

**Q.3 Write a custom validation that checks whether the promo_code is valid (use a hardcoded list or a PromoCode model). Add a descriptive error if it is not.**

```
class Login
    include ActiveModel::Model
    include ActiveModel::Attributes
    include ActiveModel::Validations

    validate :error_messages

    def error_messages
        return if promo_code.blank?
        valid_codes = ["NIK00", "WELCOME", "HELLO13"]

        unless valid_codes.include?(code: promo_code)
          errors.add(:promo_code, "is invalid or expired")
        end
    end            
end  
```
**Q.4 Add a subtotal method that accepts an array of cart line items and returns the correct total. Add a discount_amount method that applies 10% off when a valid promo code is present.**
```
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
```
**Q.5 In the console, test the form with valid data, with missing fields, and with a bad promo code. Confirm that valid?, errors.full_messages, and the calculation methods all work as expected. Add a comment to the file answering: when would you choose this over a regular ActiveRecord model?**
```
models-project(dev):010> user1 = Login.new(email:"nikhil@123.com",full_name:"nikhil choudhary",promo_code:"good",agree_to_terms: true)
=> 
#<Login:0x0000727b5bba9ed0
...
models-project(dev):011> user1.valid?
=> false
models-project(dev):012> user1.errors.full_messages
=> ["Address can't be blank", "Promo code is not a valid promo code"]
```