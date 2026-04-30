package com.warehouse.warehouseapi.repository;

import com.warehouse.warehouseapi.entity.Product;
import org.springframework.data.jpa.repository.JpaRepository;

public interface ProductRepository extends JpaRepository<Product, Integer> {
}