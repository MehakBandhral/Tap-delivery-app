package com.tap.model;

import java.util.List;

public class Order {


private int orderId;
private int userId;
private int restaurantId;
private double totalAmount;
private String status;
private String orderDate;

private String deliveryName;
private String deliveryPhone;
private String deliveryAddress;

private List<OrderItem> items;

public Order() {}

public int getOrderId() {
    return orderId;
}

public void setOrderId(int orderId) {
    this.orderId = orderId;
}

public int getUserId() {
    return userId;
}

public void setUserId(int userId) {
    this.userId = userId;
}

public int getRestaurantId() {
    return restaurantId;
}

public void setRestaurantId(int restaurantId) {
    this.restaurantId = restaurantId;
}

public double getTotalAmount() {
    return totalAmount;
}

public void setTotalAmount(double totalAmount) {
    this.totalAmount = totalAmount;
}

public String getStatus() {
    return status;
}

public void setStatus(String status) {
    this.status = status;
}

public String getOrderDate() {
    return orderDate;
}

public void setOrderDate(String orderDate) {
    this.orderDate = orderDate;
}

public String getDeliveryName() {
    return deliveryName;
}

public void setDeliveryName(String deliveryName) {
    this.deliveryName = deliveryName;
}

public String getDeliveryPhone() {
    return deliveryPhone;
}

public void setDeliveryPhone(String deliveryPhone) {
    this.deliveryPhone = deliveryPhone;
}

public String getDeliveryAddress() {
    return deliveryAddress;
}

public void setDeliveryAddress(String deliveryAddress) {
    this.deliveryAddress = deliveryAddress;
}

public List<OrderItem> getItems() {
    return items;
}

public void setItems(List<OrderItem> items) {
    this.items = items;
}


}
