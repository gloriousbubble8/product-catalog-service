package com.product.catalogue.controller;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/categories") 
public class CategoryController {
    
    @GetMapping 
    public String getCategories(){
        return "Category List";
    }
}
