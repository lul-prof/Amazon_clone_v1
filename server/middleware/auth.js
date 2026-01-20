const jwt=require('jsonwebtoken');
require('dotenv').config();


const auth=(req,res,next)=>{
    try {
        const token=req.header('auth-token');
        if(!token){
            return res.status(401).json({
                message: "Access denied. No token provided.",
                success: false
            });
        }
        const verified=jwt.verify(token,process.env.JWT_SECRET || "devlulprof254");
        if(!verified){
            return res.status(401).json({
                message: "Token verification failed. Access denied.",
                success: false
            });
        }
        req.user=verified.id;
        req.token=token;
        next();

    } catch (error) {
         res.status(500).json({
            error:error.message,
            success:false
        });
        
    }
}

module.exports = auth;
