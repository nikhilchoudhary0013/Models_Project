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
