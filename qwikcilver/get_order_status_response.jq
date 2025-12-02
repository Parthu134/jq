import "common" as c;

def data: {
  order_id: .orderId,
  reference_code: .refno,
  status_text: .statusLabel,
  should_retry: false,
  status: (if .status == "COMPLETE" then "COMPLETE" else "PENDING" end),
  cancel_allowed: .cancel.allowed,
  cancel_within: .cancel.allowedWithIn,
  vouchers: [
    {
      voucher_reference_number: "VNR-33pMfjNunPZr72Lqj1QzTvr9VhA",
      code: "VNR-33pMfjNunPZr72Lqj1QzTvr9VhA",
      pin: "VNR-33pMfjNunPZr72Lqj1QzTvr9VhA",
      claim_url: "",
      amount: ""
    },
    {
      voucher_reference_number: "VNR-3404kU0KATxPOxBc90q3LjzOR0D",
      code: "VNR-3404kU0KATxPOxBc90q3LjzOR0D",
      pin: "VNR-3404kU0KATxPOxBc90q3LjzOR0D",
      claim_url: "",
      amount: ""
    }
  ]
};

{
  success: (. | c::success),
  error: (. | c::error),
  data: (
    if ((. | type) == "object" and (.status == "COMPLETE")) then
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
        vouchers: []
      }
    end
  )
}
