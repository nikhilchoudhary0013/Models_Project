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
