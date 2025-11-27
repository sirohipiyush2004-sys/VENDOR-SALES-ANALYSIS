WITH frieghtsummary as(
select vendornumber,sum(freight) as freightcost
from Vendor_Invoice
group by vendornumber
),
PurchaseSummary AS(SELECT p.vendornumber,p.vendorname,p.brand,p.purchase_price as purchase_Price,
p.description,
pp.volume,pp.price as actual_price,
sum(p.quantity) as totalPurchase_quantity,
sum(dollars) as totalPurchase_Dollars
FROM purchases as p
join purchase_prices as pp
on p.brand=pp.brand
where purchase_price>0
group by p.vendornumber,p.vendorname,p.brand,p.description,pp.volume,pp.price,p.purchase_price
),
SalesSummary as(select vendorno,brand,
sum(salesdollar) as TotalSalesDollar,
sum(salesprice) as TotalSalesPrice,
sum(salesquantity) as TotalSalesQuantity,
sum(exsicetax) as TotalExiceTax
from SALES
group by vendorno,brand
)

select ps.vendornumber,
ps.vendorname,
ps.brand,
ps.volume,
ps.description,
ps.purchase_Price,
ps.actual_price,
ps.totalPurchase_quantity,
ps.totalPurchase_Dollars,
ss.TotalSalesPrice,
ss.TotalSalesDollar,
ss.TotalSalesQuantity,
ss.TotalExiceTax,
fs.freightcost
into vendor_summary
from PurchaseSummary as ps
left join SalesSummary as ss
on ps.vendornumber=ss.vendorno and ps.brand=ss.brand
left join frieghtsummary as fs
on ps.vendornumber=fs.vendornumber
order by ps.totalPurchase_Dollars desc;


select * from vendor_summary;





