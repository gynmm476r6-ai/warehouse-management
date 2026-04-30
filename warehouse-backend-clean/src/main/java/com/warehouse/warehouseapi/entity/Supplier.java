package com.warehouse.warehouseapi.entity;

import jakarta.persistence.*;
import lombok.Data;

@Entity
@Table(name = "supplier")
@Data
public class Supplier {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "SupplierID")
    private Integer supplierId;

    private String name;
    private String email;
    private String phone;
    private String address;
    private String contactName;
}