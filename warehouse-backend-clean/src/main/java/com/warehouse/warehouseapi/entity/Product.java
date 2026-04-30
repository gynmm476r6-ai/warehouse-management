package com.warehouse.warehouseapi.entity;

import jakarta.persistence.*;
import lombok.Data;
import java.math.BigDecimal;

@Entity
@Table(name = "product")
@Data
public class Product {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "ProductID")
    private Integer productId;

    private String sku;
    private String name;
    private String description;

    @Column(name = "supplier_id")
    private Integer supplierId;

    @Column(name = "Category_ID")
    private Integer categoryId;

    @Column(name = "reorder_level")
    private Integer reorderLevel;

    private BigDecimal length;
    private BigDecimal width;
    private BigDecimal height;
    private BigDecimal weight;

    @Column(name = "unit_of_measure")
    private String unitOfMeasure;
}