import "common" as c;

def data: 
    .body | {
        order_id: .orderId,
        reference_code: .refno,
        should_retry: false,
        status_text: .status,
        status: (if .status == "COMPLETE" then "COMPLETE" else "PENDING" end),
        cancel_allowed: .cancel.allowed,
        cancel_within: .cancel.allowedWithIn,
        currency: .currency.code,
        customer_name: .cards[0].recipientDetails.name,
        customer_email: .cards[0].recipientDetails.email,
        customer_mobile: .cards[0].recipientDetails.mobileNumber,
  vouchers: (
    .cards
    | map({
        voucher_reference_number: .cardNumber,
        code: .cardNumber,
        pin: .cardPin,
        claim_url: .activationUrl,
        amount: .amount,
        validity: .validity,
        product_name: .productName,
        image_url: (.products[.sku].images.base // .products| to_entries[0].value.images.base)
      })
  )
};
{
  success: (. | c::success),
  error: (. | c::error),
  data: (
    if ((.body | type) == "object" and (.body.status == "COMPLETE")) then
      data
    else
      {
        order_id: "",
        reference_code: "",
        should_retry: false,
        status_text: "",
        status: "PENDING",
        cancel_allowed: false,
        cancel_within: 0,
        currency: "",
        customer_name: "",
        customer_email: "",
        customer_mobile: "",
        vouchers: []
      }
    end
  )
}
