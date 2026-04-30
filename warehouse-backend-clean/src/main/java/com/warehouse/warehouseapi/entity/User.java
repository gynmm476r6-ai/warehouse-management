package com.warehouse.warehouseapi.entity;
import java.time.LocalDateTime;
import jakarta.persistence.*;
import lombok.Data;

@Entity
@Table(name = "users")
@Data
public class User {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "User_id")
    private Integer userId;

    private String username;
    private String password;
    private String employeeName;

    @Column(name = "last_login")
    private LocalDateTime lastLogin;

    @Column(name = "Role_ID")
    private Integer roleId;
}