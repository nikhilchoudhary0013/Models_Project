puts "Creates Products"

for i in 0..5
    Product.create(name: "p#{i}" , price:100 , stock_count:10 , active:true)
end    
puts "end Products"

puts "Creates Category"

for i in 1..3
    Category.create(name: "c#{i}",description:"good")
end    
