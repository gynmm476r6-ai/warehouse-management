package com.warehouse.warehouseapi.repository;

import com.warehouse.warehouseapi.entity.Supplier;
import org.springframework.data.jpa.repository.JpaRepository;

public interface SupplierRepository extends JpaRepository<Supplier, Integer> {
}