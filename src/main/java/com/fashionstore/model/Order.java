package com.fashionstore.model;

import java.util.Date;

public class Order {
    private int orderId;
    private Date orderDatetime;
    private String sessionId;
    private String paymentMode;
    private double tax;
    private double totalAmount;
    private String orderStatus;
    private int userId;

    public Order() {}

    public int getOrderId() { return orderId; }
    public void setOrderId(int orderId) { this.orderId = orderId; }

    public Date getOrderDatetime() { return orderDatetime; }
    public void setOrderDatetime(Date orderDatetime) { this.orderDatetime = orderDatetime; }

    public String getSessionId() { return sessionId; }
    public void setSessionId(String sessionId) { this.sessionId = sessionId; }

    public String getPaymentMode() { return paymentMode; }
    public void setPaymentMode(String paymentMode) { this.paymentMode = paymentMode; }

    public double getTax() { return tax; }
    public void setTax(double tax) { this.tax = tax; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public String getOrderStatus() { return orderStatus; }
    public void setOrderStatus(String orderStatus) { this.orderStatus = orderStatus; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
}
