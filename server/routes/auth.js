const express=require('express');


const bcrypt=require('bcryptjs');

const jwt=require('jsonwebtoken');

const User=require('../models/user_model.js');

const auth=require('../middleware/auth.js');


const authRouter=express.Router();

require('dotenv').config();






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

        //!Hashing password
        const salt = await bcrypt.genSaltSync(10);
        const hash = await bcrypt.hashSync(password, salt);

        let user=new User({
            name,
            email,
            password: hash,        
        })
        user=await user.save();
        res.status(200).json(
            user
        );

    }catch(err){
        res.status(500).json({
            error:err.message,
            success:false
        })

    }

});



authRouter.post('/api/login',async(req,res)=>{
    try {
        const {email,password}=req.body;

        const user=await User.findOne({ email });

        if(!user){
            return res.status(400).json({
                message: "User with this email does not exist",
                success: false
            });
        }

        const isMatch=await bcrypt.compareSync(password,user.password);

        if(!isMatch){
            return res.status(400).json({
                message: "Invalid Password",
                success: false
            });
        }

        const token=jwt.sign({id:user._id},process.env.JWT_SECRET || "devlulprof254",{expiresIn:"3h"});



        res.status(200).json({
            message: "Login successful",
            success: true,
            token:token,
            ...user._doc
        });

    } catch (error) {
        res.status(500).json({
            error:error.message,
            success:false
        });
    }
});


authRouter.post('/api/tokenValidation',async(req,res)=>{
    try {
        const token=req.header('auth-token');

        if(!token){
            return res.status(400).json({
                valid:false,
                message: "No authentication token, authorization denied",
                success: false
            });
        }
        const verified=jwt.verify(token,process.env.JWT_SECRET || "devlulprof254");
        if(!verified){
            return res.status(400).json({
                valid:false,
                message: "Token verification failed, authorization denied",
                success: false
            });
        }
        const user=await User.findById(verified.id);
        if(!user){
            return res.status(400).json({
                valid:false,
                message: "User does not exist, authorization denied",
                success: false
            });
        }
        return res.status(200).json({
            valid:true,
            message: "Token is valid",
            success: true
        });
       

    } catch (error) {
        res.status(500).json({
            error:error.message,
            success:false
        });
    }
});


authRouter.get('/api/getUserData',auth,async(req,res)=>{

    try {
        const user=await User.findById(req.user);
        res.status(200).json({
            ...user._doc,
            token:req.token
        });
    } catch (error) {
        res.status(500).json({
            error:error.message,
            success:false
        });
    }
    

});




module.exports=authRouter;

