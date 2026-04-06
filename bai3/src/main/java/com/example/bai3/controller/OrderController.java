package com.example.bai3.controller;

import com.example.bai3.model.Order;
import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import java.util.*;

@Controller
public class OrderController {
    @Autowired
    private ServletContext application;

    @GetMapping("/orders")
    public String listOrders(HttpSession session, Model model) {
        // Kiểm tra quyền truy cập (Session check)
        if (session.getAttribute("loggedUser") == null) {
            return "redirect:/login";
        }

        // 1. Tạo danh sách đơn hàng giả
        List<Order> list = Arrays.asList(
                new Order("ORD-001", "Macbook Pro M3", 45000000, new Date()),
                new Order("ORD-002", "Bàn phím cơ AKKO", 1200000, new Date()),
                new Order("ORD-003", "Màn hình Dell Ultrasharp", 8500000, new Date())
        );
        model.addAttribute("orderList", list);

        // 2. Cập nhật bộ đếm toàn cục (Application Scope) - Chống Race Condition
        synchronized (application) {
            Integer count = (Integer) application.getAttribute("totalViewCount");
            if (count == null) count = 0;
            application.setAttribute("totalViewCount", count + 1);
        }

        return "orders";
    }
}