package com.shopping.product.controllers;

import com.shopping.product.dtos.productDtos.CreateProductDto;
import com.shopping.product.dtos.productDtos.ProductResponseDto;
import com.shopping.product.dtos.productDtos.UpdateProductRepo;
import com.shopping.product.records.products.ProductResponse;
//import com.shopping.product.services.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@Validated
@RequestMapping("/api/v1/products")
public class ProductController {

//    @Autowired
//    private ProductService productService;

    //create product
    @PostMapping("/{categoryid}")
    public ResponseEntity<String> createProduct(@PathVariable Long categoryid, @RequestBody List<CreateProductDto> productDto){
        return ResponseEntity.status(HttpStatus.CREATED).body("List of product by category id "+ categoryid);
    }

    //get product by its id
    @GetMapping("/{productId}/product")
    public ResponseEntity<String> product(@PathVariable Long productId){
        return ResponseEntity.status(HttpStatus.OK).body("product with product id "+ productId);
    }

    //list of products
    @GetMapping
    public ResponseEntity<String> products(){
        return ResponseEntity.status(HttpStatus.OK).body("Product fetched successfully");
    }

    //delete product by its id
    @DeleteMapping("/{productId}")
    public ResponseEntity<String> removeProduct(@PathVariable Long productId){
        return ResponseEntity.status(HttpStatus.OK).body("Product removed successfully "+ productId);
    }

    //update product by its id and take data from user in json form
    @PutMapping("/{productId}")
    public ResponseEntity<String> updateProduct(@PathVariable Long productId, @RequestBody UpdateProductRepo request){
        return ResponseEntity.ok("product updated successfully");
    }

    //List of products by category id
    @GetMapping("/{categoryId}")
    public ResponseEntity<String> productsByCategoryId(@PathVariable Long categoryId){
        return ResponseEntity.ok("List of product "+ categoryId);
    }

}
