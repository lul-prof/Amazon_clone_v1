//package imports
const express = require('express');

const mongoose = require('mongoose');

const cors = require('cors');

require('dotenv').config();




//file imports
const authRouter=require("./routes/auth.js");

const adminRouter=require("./routes/admin.js");

const productRouter=require("./routes/product.js");

const userRouter=require("./routes/user.js");




//Init
const app = express();

const MONGODB_URL =process.env.MONGODB_URL;

const PORT = process.env.PORT || 3000;

//middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(authRouter);
app.use(adminRouter);
app.use(productRouter);
app.use(userRouter);



mongoose.connect(MONGODB_URL).then(()=>{
    console.log("Connected to MongoDB");
}).catch((err)=>{
    console.log("Error connecting to MongoDB",err);
});



//Routes
app.get('/', (req, res) => {
  res.json({ 
    message: 'Server is running',
    status: 'success',
    code:'API Working' 
});
});




app.listen(PORT,"0.0.0.0",() => {
  console.log(`Server is running on port ${PORT}`);
});