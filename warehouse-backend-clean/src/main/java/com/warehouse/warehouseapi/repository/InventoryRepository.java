package com.warehouse.warehouseapi.repository;

import com.warehouse.warehouseapi.entity.Inventory;
import org.springframework.data.jpa.repository.JpaRepository;

public interface InventoryRepository extends JpaRepository<Inventory, Integer> {
}