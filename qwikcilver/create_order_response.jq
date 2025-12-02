import "common" as c;

def data: {
  order_id: .orderId,
  reference_code: .refno,
  status_text: .status,
  should_retry: false,
  status: (if .status == "COMPLETE" then "COMPLETE" else "PENDING" end),
  cancel_allowed: .cancel.allowed,
  cancel_within: .cancel.allowedWithIn,
  currency_code: .currency.code,
  currency_symbol: .currency.symbol,
  total_balance: (.payments[0].balance // ""),
  vouchers: [
    .cards[] | {
      sku: .sku,
      product_name: .productName,
      amount: .amount,
      pin: .cardPin,
      claim_url: .activationUrl,
      voucher_reference_number: .cardNumber,
      validity: .validity,
      issuance_date: .issuanceDate,
      recipient_name: .recipientDetails.name,
      recipient_email: .recipientDetails.email,
      recipient_mobile: .recipientDetails.mobileNumber,
      delivery_mode: .recipientDetails.delivery.mode,
      sms_status: .recipientDetails.delivery.status.sms.status,
      sms_reason: .recipientDetails.delivery.status.sms.reason,
      email_status: .recipientDetails.delivery.status.email.status,
      email_reason: .recipientDetails.delivery.status.email.reason,
      product_image: .products[.sku].images.base
    }
  ]
};

{
  success: (. | c::success),
  error: (. | c::error),
  data: (
    if ((. | type) == "object" and (.status == "Completed")) then
      data
    else
      {
        order_id: "",
        reference_code: "",
        status_text: "",
        should_retry: false,
        status: "PENDING",
        cancel_allowed: false,
        cancel_within: 0,
        currency_code: "",
        currency_symbol: "",
        total_balance: "",
        vouchers: []
      }
    end
  )
}
