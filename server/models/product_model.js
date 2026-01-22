const mongoose =require('mongoose');

const ratingSchema=require('./rating.js'); 

const productSchema=mongoose.Schema({
    name:{
        type:String,
        required:true,  
        trim:true
    },
    description:{
        type:String,
        required:true,
        trim:true
    },
    price:{
        type:Number,
        required:true
    },
    category:{
        type:String,
        required:true,
        trim:true
    },
    quantity:{
        type:Number,
        required:true
    },
    images:[{
        type:String,
        required:true
    }],
    createdAt:{
        type:Date,
        default:Date.now
    },
    ratings:[ratingSchema]   
});


const Product=mongoose.model('Product',productSchema);

module.exports={Product, productSchema};