use northwind;

-- 1. Add a new supplier.
insert into suppliers(
    companyname, 
    contactname, 
    contacttitle, 
    address, 
    city,  
    country, 
    phone)
values(
    "Brooklyn Desserts",
    "Tom Johnson",
    "Purchasing Manager",
    "128 Albany Ave",
    "New York",
    "United States",
    "(628) 000-0000"
);

-- 2. Add a new product provided by that supplier
insert into products(
    productname, 
    supplierid, 
    categoryid, 
    quantityperunit,
    unitprice,
    unitsinstock,
    unitsonorder,
    reorderlevel,
    discontinued
)
VALUES(
    "Matcha cookies",
    (select supplierid from suppliers where companyname = "Brooklyn Desserts"),
    3,
    10,
    22.75,
    5,
    0,
    2,
    0
);

-- 3. List all products and their suppliers.
select * 
from products
right join Suppliers
    on products.supplierid = suppliers.supplierid;

-- 4. Raise the price of your new product by 15%.
update products
set unitprice = unitprice + unitprice * 15 / 100
where productid = 78;

-- 5. List the products and prices of all products from that supplier.
SELECT
    productid,
    productname,
    unitprice
from products
join Suppliers on products.supplierid = suppliers.supplierid
where products.supplierid = 30;

-- 6. Delete the new product.
delete from products
where productid = 78;

-- 7. Delete the new supplier.
delete from Suppliers
where supplierid = 30;

-- 8. List all products.
select * from products;

-- 9. List all suppliers.
select * from suppliers;