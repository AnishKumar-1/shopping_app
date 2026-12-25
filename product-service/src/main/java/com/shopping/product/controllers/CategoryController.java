package com.shopping.product.controllers;

import com.shopping.product.dtos.categoryDtos.CategoryResponseDto;
import com.shopping.product.dtos.categoryDtos.CategoryResult;
import com.shopping.product.dtos.categoryDtos.CategoryUpdateDto;
import com.shopping.product.dtos.categoryDtos.CreateCategoryDto;
//import com.shopping.product.services.CategoryService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Min;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

@RestController
@Validated
@RequestMapping("/api/v1/categories")
public class CategoryController {

//    @Autowired
//    private CategoryService categoryService;
    //This is to create category
    @PostMapping
    public ResponseEntity<String> createCategory(@Valid @RequestBody CreateCategoryDto dto){
      return ResponseEntity.status(HttpStatus.CREATED).body("Category created successfully: " + dto.getName());
    }
    //get category by its id
    @GetMapping("/{id}")
    public ResponseEntity<String> categoryById(@PathVariable @Min(1) Long id ){
        return ResponseEntity.ok("Category found with id: " + id);
    }

    //list all category data
    @GetMapping
    public ResponseEntity<String> allCategories(){
        CategoryResult result=new CategoryResult();
//        result.setCategories(categoryService.categories());
        return ResponseEntity.ok("Category found with all categories: ");
    }

    //delete category by its ID
    @DeleteMapping("/{id}")
    public ResponseEntity<String> removeCategory(@PathVariable @Min(1) Long id){
        return ResponseEntity.ok("Category found with id: " + id);
    }

    //update category name and description
    @PatchMapping("/{id}")
    public ResponseEntity<String> updateCategory(@PathVariable @Min(1) Long id, @RequestBody CategoryUpdateDto categoryUpdateDto){
     return ResponseEntity.status(HttpStatus.OK).body("Category found with id: " + id);
    }
}
