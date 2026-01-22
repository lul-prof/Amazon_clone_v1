const express=require('express');

const adminRouter=express.Router();

const auth=require('../middleware/admin.js');

const {Product}=require('../models/product_model.js');

const adminAuth = require('../middleware/admin.js');


//Add product route
adminRouter.post('/admin/add-product',auth,async(req,res)=>{
    try {
        const {name,description,price,category,quantity,images}=req.body;

        let product=new Product({
            name,
            description,
            price,
            category,
            quantity,
            images
        });
        product=await product.save();
        res.status(200).json(product);  
        
    } catch (error) {
        res.status(500).json({
            error:error.message,
            success:false
        });
    }


});

//get all products route
adminRouter.get('/admin/get-products',adminAuth,async(req,res)=>{
    try {
        const products=await Product.find({});
        res.status(200).json(products);
    } catch (e) {
        res.status(500).json({
            error:e.message,
            success:false
        })
        
    }
});


//delete product route
adminRouter.post('/admin/delete-product',auth,async(req,res)=>{
    try {
        const {id}=req.body;
        const product= await Product.findByIdAndDelete(id);

        if(!product){
            res.status(400).json({
                message:"product not found",
                success:false
            });
        }
        res.status(200).json({
            message:"Product deleted successfully",
            success:true
        });
        
        
    } catch (e) {
        res.status(500).json({
            error:e.message,
            success:false
        });
        
    }
});

module.exports=adminRouter;