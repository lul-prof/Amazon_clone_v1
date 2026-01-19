const express=require('express');

const User=require('../models/user_model.js');


const authRouter=express.Router();

authRouter.post('/api/login',(req,res)=>{
    //login logic here
    res.json({message:'Login route'});
});

authRouter.post('/api/signup', async(req,res)=> {
    
    try{

        const {name,email,password}=req.body;

        const exsistingUser= await User.findOne({ email });

        if(exsistingUser){
            return res.status(400).json({
                message: "User with this email already exists",
                success: false
            });
        }
        let user=new User({
            name,
            email,
            password,        
        })
        user=await user.save();
        res.status(200).json(
            user
        );

    }catch(err){
        res.status().json({
            message:"Error"
        })

    }

});

module.exports=authRouter;

