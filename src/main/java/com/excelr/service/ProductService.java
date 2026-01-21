package com.excelr.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.excelr.Repository.ProductRepository;
import com.excelr.entity.Product;

@Service
public class ProductService {
	
	@Autowired
	private ProductRepository productRepository;
	
	
//	public void show()
//	{
//		System.out.println("show method excuted");
//		Product p1=new Product(101,"Rom",890);
//		Product p2=new Product(102,"keyboard",1000);
//		Product p3=new Product(103,"laptop",89000);
//		Product p4=new Product(104,"ryzen 5",8909);
//		productRepository.saveAll(Arrays.asList(p1,p2,p3,p4));
//	}
	
	public List<Product> getAllRecords() {
		
		return productRepository.findAll();
		
	}
	
	public Product getSingleRecord(Integer productId)
	{
		return productRepository.findByProductId(productId);
		
	}
	
	public Product insert(Product product)
	{
		return productRepository.save(product);
	}
	
	public void delete(Integer productId)
	{
		productRepository.deleteById(productId);
	}
	public boolean checkIfExists(Integer productId) {
	    return productRepository.existsById(productId);
	}

	
}