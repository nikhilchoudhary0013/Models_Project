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
