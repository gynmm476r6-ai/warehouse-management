package com.warehouse.warehouseapi.repository;

import com.warehouse.warehouseapi.entity.Customer;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CustomerRepository extends JpaRepository<Customer, Integer> {
}