package com.warehouse.warehouseapi.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.time.LocalDate;
import java.math.BigDecimal;

@Entity
@Table(name = "inventory")
@Data
public class Inventory {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "Inventory_id")
    private Integer inventoryId;

    @Column(name = "ProductID")
    private Integer productId;

    @Column(name = "LocationID")
    private Integer locationId;

    @Column(name = "Quantity_on_hand")
    private Integer quantityOnHand;

    @Column(name = "quantity_allocated")
    private Integer quantityAllocated;

    @Column(name = "lot_number")
    private String lotNumber;

    @Column(name = "expiration_date")
    private LocalDate expirationDate;

    private String status;
}