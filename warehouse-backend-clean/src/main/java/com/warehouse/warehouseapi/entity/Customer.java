package com.warehouse.warehouseapi.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Table(name = "customer")
@Data
public class Customer {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Customer_ID")
    private Integer customerId;

    private String name;
    private String email;
    private String phone;
    private String contactName;
    private String shippingAddress;
    private String address;
}