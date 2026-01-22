const express=require('express');

const productRouter=express.Router();

const auth=require('../middleware/auth.js');
const {Product} = require('../models/product_model.js');


//get all products by category route
productRouter.get('/api/products',auth,async(req,res)=>{
    try {
        const products=await Product.find({category: req.query.category});
        res.status(200).json(products);
        
        
    } catch (e) {
        res.status(500).json({
            error:e.message,
            success:false
        });
        
    }
});

//get searched products 
productRouter.get('/api/products/search/:name',auth,async(req,res)=>{
    try {
        const products=await Product.find(
            {name: {$regex: req.params.name, $options: 'i'}}
        );
        res.status(200).json(products);
        
        
    } catch (e) {
        res.status(500).json({
            error:e.message,
            success:false
        });
        
    }
});

productRouter.post('/api/rate-product',auth,async(req,res)=>{
    try {
        const {id,rating}=req.body;
        let product=await Product.findById(id);

        for(let i=0;i<product.ratings.length;i++){
            if(product.ratings[i].userId==req.user){
                product.ratings.splice(i,1);
                break;
            }
        }

        const ratingSchema={
            userId:req.user,
            rating:rating
        };

        product.ratings.push(ratingSchema);
        await product.save();

        res.status(200).json({
            success:true
        });

    } catch (e) {
        res.status(500).json({
            error:e.message,
            success:false
        })
        
    }
});

//deal of the day route
productRouter.get('/api/deal-of-day',auth,async(req,res)=>{
    try {
        let products=await Product.find({});

        products=products.sort((a,b)=>{
            let aSum=0;
            let bSum=0;
            for(let i=0;i<a.ratings.length;i++){
                aSum+=a.ratings[i].rating;
            }
            for(let i=0;i<b.ratings.length;i++){
                bSum+=b.ratings[i].rating;
            }
            return aSum<bSum ? 1 : -1;

        });

        res.status(200).json(products[0]);

    } catch (e) {

        res.status(500).json({
            error:e.message,
            success:false
        });
    }
    });

module.exports=productRouter;