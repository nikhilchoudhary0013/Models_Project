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