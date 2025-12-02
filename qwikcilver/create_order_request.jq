import "common" as c;

{
  ProductID: (.products[0].sku),
  Quantity: ((.products[0].qty // 1) | tostring),
  Denomination: .products[0].price,
  RecipientFirstname: .address.firstname,
  RecipientLastname: (.address.lastname // ""),
  RecipientEmail: .address.email,
  RecipientMobile: (.address.telephone // ""),
  RecipientCity: (.address.city // ""),
  RecipientCountry: (.address.country // ""),
  RecipientPostcode: (.address.postcode // ""),
  BillingFirstname: .billing.firstname,
  BillingLastname: (.billing.lastname // ""),
  BillingEmail: .billing.email,
  BillingMobile: (.billing.telephone // ""),
  BillingCity: (.billing.city // ""),
  BillingCountry: (.billing.country // ""),
  BillingPostcode: (.billing.postcode // ""),
  CustomerOrderID: .refno,
  SyncOnly: (.syncOnly // false)
}
+ c::optional("Currency"; .products[0].currency)
+ c::optional("CurrencyCode"; .products[0].currencyCode)
+ c::optional("VendorWalletId"; .vendorWalletID)
+ c::optional("PaymentCode"; .payments[0].code)
+ c::optional("PaymentAmount"; .payments[0].amount)
+ c::optional("PONumber"; .payments[0].poNumber)
+ c::optional("ProductName"; .products[0].name)
