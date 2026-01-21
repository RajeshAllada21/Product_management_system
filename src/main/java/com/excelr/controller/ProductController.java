package com.excelr.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.excelr.entity.Product;
import com.excelr.service.ProductService;

import jakarta.validation.Valid;

@Controller
public class ProductController {

	
	@Autowired
	private  ProductService  productService;
	
	
	@GetMapping("/crudform")
	public String Links(Model model)
	{
		model.addAttribute("msg","Product Management System");
		return "main";	
	}
	
	
	@GetMapping("/insert1")
	public String getform(Model model)
	{
		model.addAttribute("pro",new Product());
		return "save";
	}
	
	@GetMapping("/update1")
	public String updateform(Model model)
	{
		model.addAttribute("pro1",new Product());
		return "update";
	}
	
	@GetMapping("/getdata")
	public String retriveForm(Model model)
	{
		model.addAttribute("retrieve","Retrieve page");
		return "getretrieve";
	}
	
	@PostMapping("/retrieve1")
	public String getretrievedata(@RequestParam("ProductId") Integer productId,Model model )
	{
		Product data=productService.getSingleRecord(productId);
		
		if (data==null)
		{
			model.addAttribute("error","Product not found");
		}
		else
		{
			model.addAttribute("msg2",data);
		}
		return "retrieve";
	}
	
	
	@PostMapping("/data")
	public String insertrecord(@Valid @ModelAttribute("pro") Product product, BindingResult result,Model model)
	{
		if(result.hasErrors())
		{
			return "save";
		}
		if (productService.checkIfExists(product.getProductId()))
		{
			model.addAttribute("msg","Id already exist try Any new ID...");
		}
		else 
		{
			model.addAttribute("msg","Product saved successfully Thank u for Visiting our page:)");
			productService.insert(product);
		}
		return "success";
		
		
	}
	
	@GetMapping("/delete1")
	public String getdelete(Model model)
	{
		return "deleteform";
	}
	
	@PostMapping("/del")
	public String deleterecord(@RequestParam("ProductId") Integer productId,Model model)
	{
		productService.delete(productId);
		model.addAttribute("msg1","Record is deleted successfully Do not Worry :)");
		return "deletesuccess";
	}
	
	
}
