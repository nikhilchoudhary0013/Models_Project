nikhilchoudhary@developer:~/Desktop/Models_Project$ rails c
Loading development environment (Rails 8.1.3)
models-project(dev):001> 
```
Product.column_names
```
=> ["id", "name", "price", "stock_count", "active", "created_at", "updated_at"]
models-project(dev):002> Category.column_names
=> ["id", "name", "description", "created_at", "updated_at"]
models-project(dev):003>
```
 Product.create(name:"T-shirt ",price:500,stock_count:5,active:true)
```

  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='ModelsProject'*/
  Product Create (0.5ms)  INSERT INTO "products" ("name", "price", "stock_count", "active", "created_at", "updated_at") VALUES ('T-shirt ', 500.0, 5, TRUE, '2026-04-21 06:41:50.554485', '2026-04-21 06:41:50.554485') RETURNING "id" /*application='ModelsProject'*/
  TRANSACTION (2.4ms)  COMMIT TRANSACTION /*application='ModelsProject'*/
=> #<Product:0x00007af61ea6c270 id: 1, name: "T-shirt ", price: 0.5e3, stock_count: 5, active: true, created_at: "2026-04-21 06:41:50.554485000 +0000", updated_at: "2026-04-21 06:41:50.554485000 +0000">
models-project(dev):004> Product.all
  Product Load (0.1ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='ModelsProject'*/
=> [#<Product:0x00007af61e40be08 id: 1, name: "T-shirt ", price: 0.5e3, stock_count: 5, active: true, created_at: "2026-04-21 06:41:50.554485000 +0000", updated_at: "2026-04-21 06:41:50.554485000 +0000">]
models-project(dev):005> Product.new(name:"shirt",price:1200,stock_count:5,active:true)
=> #<Product:0x00007af61e3d2450 id: nil, name: "shirt", price: 0.12e4, stock_count: 5, active: true, created_at: nil, updated_at: nil>
models-project(dev):006> Product.all
  Product Load (0.2ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='ModelsProject'*/
=> [#<Product:0x00007af61e39d980 id: 1, name: "T-shirt ", price: 0.5e3, stock_count: 5, active: true, created_at: "2026-04-21 06:41:50.554485000 +0000", updated_at: "2026-04-21 06:41:50.554485000 +0000">]
models-project(dev):007> product = Product.new(name:"shirt",price:1200,stock_count:5,active:true)
=> #<Product:0x00007af61e3ab198 id: nil, name: "shirt", price: 0.12e4, stock_count: 5, active: true, created_at: nil, updated_at: nil>
models-project(dev):008> product.save
  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='ModelsProject'*/
  Product Create (0.5ms)  INSERT INTO "products" ("name", "price", "stock_count", "active", "created_at", "updated_at") VALUES ('shirt', 1200.0, 5, TRUE, '2026-04-21 06:47:59.893331', '2026-04-21 06:47:59.893331') RETURNING "id" /*application='ModelsProject'*/
  TRANSACTION (0.1ms)  COMMIT TRANSACTION /*application='ModelsProject'*/
=> true
models-project(dev):009> Product.all
  Product Load (0.3ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='ModelsProject'*/
=> 
[#<Product:0x00007af61e267a98 id: 1, name: "T-shirt ", price: 0.5e3, stock_count: 5, active: true, created_at: "2026-04-21 06:41:50.554485000 +0000", updated_at: "2026-04-21 06:41:50.554485000 +0000">,
 #<Product:0x00007af61e267958 id: 2, name: "shirt", price: 0.12e4, stock_count: 5, active: true, created_at: "2026-04-21 06:47:59.893331000 +0000", updated_at: "2026-04-21 06:47:59.893331000 +0000">]
models-project(dev):010> Product.create!(name:"pants ",price:900,stock_count:5,active:true)
  TRANSACTION (0.0ms)  BEGIN immediate TRANSACTION /*application='ModelsProject'*/
  Product Create (0.9ms)  INSERT INTO "products" ("name", "price", "stock_count", "active", "created_at", "updated_at") VALUES ('pants ', 900.0, 5, TRUE, '2026-04-21 06:56:58.081083', '2026-04-21 06:56:58.081083') RETURNING "id" /*application='ModelsProject'*/
  TRANSACTION (2.8ms)  COMMIT TRANSACTION /*application='ModelsProject'*/
=> #<Product:0x00007af61e290f10 id: 3, name: "pants ", price: 0.9e3, stock_count: 5, active: true, created_at: "2026-04-21 06:56:58.081083000 +0000", updated_at: "2026-04-21 06:56:58.081083000 +0000">
models-project(dev):011> Product.all
  Product Load (0.2ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='ModelsProject'*/
=> 
[#<Product:0x00007af61e40eb08 id: 1, name: "T-shirt ", price: 0.5e3, stock_count: 5, active: true, created_at: "2026-04-21 06:41:50.554485000 +0000", updated_at: "2026-04-21 06:41:50.554485000 +0000">,
 #<Product:0x00007af61e40e9c8 id: 2, name: "shirt", price: 0.12e4, stock_count: 5, active: true, created_at: "2026-04-21 06:47:59.893331000 +0000", updated_at: "2026-04-21 06:47:59.893331000 +0000">,
 #<Product:0x00007af61e40e888 id: 3, name: "pants ", price: 0.9e3, stock_count: 5, active: true, created_at: "2026-04-21 06:56:58.081083000 +0000", updated_at: "2026-04-21 06:56:58.081083000 +0000">]
models-project(dev):012> Product.find(2)
  Product Load (0.2ms)  SELECT "products".* FROM "products" WHERE "products"."id" = 2 LIMIT 1 /*application='ModelsProject'*/
=> #<Product:0x00007af61e409c48 id: 2, name: "shirt", price: 0.12e4, stock_count: 5, active: true, created_at: "2026-04-21 06:47:59.893331000 +0000", updated_at: "2026-04-21 06:47:59.893331000 +0000">
models-project(dev):013> Product.find(name:"shirt")
  Product Load (0.2ms)  SELECT "products".* FROM "products" WHERE "products"."id" = NULL LIMIT 1 /*application='ModelsProject'*/
(models-project):13:in `<main>': Couldn't find Product with 'id'={:name=>"shirt"} (ActiveRecord::RecordNotFound)
models-project(dev):014> Product.find_by(name:"shirt")
  Product Load (0.2ms)  SELECT "products".* FROM "products" WHERE "products"."name" = 'shirt' LIMIT 1 /*application='ModelsProject'*/
=> #<Product:0x00007af61e25bf40 id: 2, name: "shirt", price: 0.12e4, stock_count: 5, active: true, created_at: "2026-04-21 06:47:59.893331000 +0000", updated_at: "2026-04-21 06:47:59.893331000 +0000">
models-project(dev):015> f = Product.find(1)
  Product Load (0.2ms)  SELECT "products".* FROM "products" WHERE "products"."id" = 1 LIMIT 1 /*application='ModelsProject'*/
=> #<Product:0x00007af61e25b180 id: 1, name: "T-shirt ", price: 0.5e3, stock_count: 5, active: true, created_at: "2026-04-21 06:41:50.554485000 +0000", updated_at: "2026-04-21 06:41:50.554485000 +0000">
models-project(dev):016> f.price
=> 0.5e3
models-project(dev):017> f.price = 700
=> 700
models-project(dev):018> f.save
  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='ModelsProject'*/
  Product Update (0.4ms)  UPDATE "products" SET "price" = 700.0, "updated_at" = '2026-04-21 07:01:20.813998' WHERE "products"."id" = 1 /*application='ModelsProject'*/
  TRANSACTION (0.1ms)  COMMIT TRANSACTION /*application='ModelsProject'*/
=> true
models-project(dev):019> f.update(price:800)
  TRANSACTION (0.2ms)  BEGIN immediate TRANSACTION /*application='ModelsProject'*/
  Product Update (0.6ms)  UPDATE "products" SET "price" = 800.0, "updated_at" = '2026-04-21 07:05:14.568856' WHERE "products"."id" = 1 /*application='ModelsProject'*/
  TRANSACTION (0.1ms)  COMMIT TRANSACTION /*application='ModelsProject'*/
=> true
models-project(dev):020> f
=> #<Product:0x00007af61e25b180 id: 1, name: "T-shirt ", price: 0.8e3, stock_count: 5, active: true, created_at: "2026-04-21 06:41:50.554485000 +0000", updated_at: "2026-04-21 07:05:14.568856000 +0000">
models-project(dev):021> Product.all
  Product Load (0.3ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='ModelsProject'*/
=> 
[#<Product:0x00007af61e25d0c0 id: 1, name: "T-shirt ", price: 0.8e3, stock_count: 5, active: true, created_at: "2026-04-21 06:41:50.554485000 +0000", updated_at: "2026-04-21 07:05:14.568856000 +0000">,
 #<Product:0x00007af61e25cf80 id: 2, name: "shirt", price: 0.12e4, stock_count: 5, active: true, created_at: "2026-04-21 06:47:59.893331000 +0000", updated_at: "2026-04-21 06:47:59.893331000 +0000">,
 #<Product:0x00007af61e25ce40 id: 3, name: "pants ", price: 0.9e3, stock_count: 5, active: true, created_at: "2026-04-21 06:56:58.081083000 +0000", updated_at: "2026-04-21 06:56:58.081083000 +0000">]
models-project(dev):022> d = Product.find(3)
  Product Load (0.2ms)  SELECT "products".* FROM "products" WHERE "products"."id" = 3 LIMIT 1 /*application='ModelsProject'*/
=> #<Product:0x00007af61e40bb88 id: 3, name: "pants ", price: 0.9e3, stock_count: 5, active: true, created_at: "2026-04-21 06:56:58.081083000 +0000", updated_at: "2026-04-21 06:56:58.081083000 +0000">
models-project(dev):023> d.destroy
  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='ModelsProject'*/
  Product Destroy (0.4ms)  DELETE FROM "products" WHERE "products"."id" = 3 /*application='ModelsProject'*/
  TRANSACTION (0.1ms)  COMMIT TRANSACTION /*application='ModelsProject'*/
=> #<Product:0x00007af61e40bb88 id: 3, name: "pants ", price: 0.9e3, stock_count: 5, active: true, created_at: "2026-04-21 06:56:58.081083000 +0000", updated_at: "2026-04-21 06:56:58.081083000 +0000">
models-project(dev):024> Product.all
  Product Load (0.3ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='ModelsProject'*/
=> 
[#<Product:0x00007af61e40d848 id: 1, name: "T-shirt ", price: 0.8e3, stock_count: 5, active: true, created_at: "2026-04-21 06:41:50.554485000 +0000", updated_at: "2026-04-21 07:05:14.568856000 +0000">,
 #<Product:0x00007af61e40d708 id: 2, name: "shirt", price: 0.12e4, stock_count: 5, active: true, created_at: "2026-04-21 06:47:59.893331000 +0000", updated_at: "2026-04-21 06:47:59.893331000 +0000">]
models-project(dev):025> exit

nikhilchoudhary@developer:~/Desktop/Models_Project$ bin/rails g migration AddSkuToProducts sku:string:uniq
      invoke  active_record
      create    db/migrate/20260421094049_add_sku_to_products.rb
nikhilchoudhary@developer:~/Desktop/Models_Project$ bin/rails g migration AddFeaturedToProduct featured:boolean
      invoke  active_record
      create    db/migrate/20260421094251_add_featured_to_product.rb
nikhilchoudhary@developer:~/Desktop/Models_Project$ bin/rails db:migrate
== 20260421094049 AddSkuToProducts: migrating =================================
-- add_column(:products, :sku, :string)
   -> 0.0011s
-- add_index(:products, :sku, {:unique=>true})
   -> 0.0005s
== 20260421094049 AddSkuToProducts: migrated (0.0016s) ========================

== 20260421094251 AddFeaturedToProduct: migrating =============================
-- add_column(:products, :featured, :boolean)
   -> 0.0010s
== 20260421094251 AddFeaturedToProduct: migrated (0.0010s) ====================

nikhilchoudhary@developer:~/Desktop/Models_Project$ rails c
Loading development environment (Rails 8.1.3)
models-project(dev):001> Product.column_names
=> ["id", "name", "price", "stock_count", "active", "created_at", "updated_at", "sku", "featured"]
models-project(dev):002> Category.column_names
=> ["id", "name", "description", "created_at", "updated_at"]
models-project(dev):003> exit
nikhilchoudhary@developer:~/Desktop/Models_Project$ bin/rails g model InventoryLogs Product:references quantity:integer reason:text
[WARNING] The model name 'InventoryLogs' was recognized as a plural, using the singular 'InventoryLog' instead. Override with --force-plural or setup custom inflection rules for this noun before running the generator.
      invoke  active_record
      create    db/migrate/20260421102302_create_inventory_logs.rb
      create    app/models/inventory_log.rb
      invoke    test_unit
      create      test/models/inventory_log_test.rb
      create      test/fixtures/inventory_logs.yml
nikhilchoudhary@developer:~/Desktop/Models_Project$ bin/rails db:migrate
== 20260421102302 CreateInventoryLogs: migrating ==============================
-- create_table(:inventory_logs)
   -> 0.0019s
== 20260421102302 CreateInventoryLogs: migrated (0.0019s) =====================

nikhilchoudhary@developer:~/Desktop/Models_Project$ rails c
Loading development environment (Rails 8.1.3)
models-project(dev):001> Product.column_names
=> ["id", "name", "price", "stock_count", "active", "created_at", "updated_at", "sku", "featured"]
models-project(dev):002> InventoryLog.column_names
=> ["id", "Product_id", "quantity", "reason", "created_at", "updated_at"]
models-project(dev):003> product = Product.find(1)
  Product Load (0.2ms)  SELECT "products".* FROM "products" WHERE "products"."id" = 1 LIMIT 1 /*application='ModelsProject'*/
=> 
#<Product:0x00007be1b7f10af8
...
models-project(dev):004> product.price
=> 0.8e3
models-project(dev):005> product.price = 850
=> 850
models-project(dev):006> product.save
  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='ModelsProject'*/
  Product Update (0.6ms)  UPDATE "products" SET "price" = 850.0, "updated_at" = '2026-04-21 10:37:14.117775' WHERE "products"."id" = 1 /*application='ModelsProject'*/
  TRANSACTION (1.7ms)  COMMIT TRANSACTION /*application='ModelsProject'*/
=> true
models-project(dev):007> InventoryLog.column_names
=> ["id", "Product_id", "quantity", "reason", "created_at", "updated_at"]



nikhilchoudhary@developer:~/Desktop/Models_Project$ bin/rails db:migrate:status

database: storage/development.sqlite3

 Status   Migration ID    Migration Name
--------------------------------------------------
   up     20260421063337  Create products
   up     20260421063532  Create categories
   up     20260421094049  Add sku to products
   up     20260421094251  Add featured to product
   up     20260421102302  Create inventory logs
   up     20260422054513  Skuvalue

nikhilchoudhary@developer:~/Desktop/Models_Project$ 