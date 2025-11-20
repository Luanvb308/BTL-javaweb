package com.javaweb.model.dto;

import java.math.BigDecimal;
import java.util.Date;

public class PaymentDTO extends AbstractDTO {

    private Long orderId;
    private BigDecimal amount;
    private String status;
    private String method;
    private Date paymentDate;

    public Long getOrderId() { return orderId; }
    public void setOrderId(Long orderId) { this.orderId = orderId; }
    public BigDecimal getAmount() { return amount; }
    public void setAmount(BigDecimal amount) { this.amount = amount; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getMethod() { return method; }
    public void setMethod(String method) { this.method = method; }
    public Date getPaymentDate() { return paymentDate; }
    public void setPaymentDate(Date paymentDate) { this.paymentDate = paymentDate; }
}
