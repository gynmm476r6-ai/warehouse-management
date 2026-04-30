package com.warehouse.warehouseapi.controller;

import com.warehouse.warehouseapi.entity.User;
import com.warehouse.warehouseapi.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/auth")
@CrossOrigin(origins = "*")
public class AuthController {

    @Autowired
    private UserRepository userRepository;

    @PostMapping("/login")
    public Map<String, String> login(@RequestBody Map<String, String> loginRequest) {
        String username = loginRequest.get("username");
        String password = loginRequest.get("password");
        Map<String, String> response = new HashMap<>();

        User user = userRepository.findByUsername(username).orElse(null);
        if (user != null && user.getPassword().equals(password)) {
            response.put("token", "simple-token-" + username);
            response.put("message", "Đăng nhập thành công");
        } else {
            response.put("error", "Sai tài khoản hoặc mật khẩu");
        }
        return response;
    }
}