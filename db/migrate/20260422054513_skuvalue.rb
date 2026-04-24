class Skuvalue < ActiveRecord::Migration[8.1]
  def up

    execute "UPDATE products SET sku = CONCAT('PROD-', id) WHERE sku IS NULL "

    change_column_null :products, :sku, false
  end

  def down
    change_column_null :products, :sku, true
  end  
end
