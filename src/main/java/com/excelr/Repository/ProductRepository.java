package com.excelr.Repository;

import org.springframework.data.jpa.repository.JpaRepository;

import com.excelr.entity.Product;

public interface ProductRepository extends JpaRepository<Product,Integer>{
	 Product findByProductId(Integer productId);
	

}
