const express = require('express');
const userRouter = express.Router();

const auth = require('../middleware/auth.js');
const { Product } = require('../models/product_model.js');
const User = require('../models/user_model.js');

userRouter.post('/api/add-to-cart', auth, async (req, res) => {
    try {
        const { id } = req.body;
        const product = await Product.findById(id);

        let user = await User.findById(req.user);

        if (user.cart.length == 0) {
            user.cart.push({ product, quantity: 1 });
        } else {
            let isProductFound = false;
            
            for (let i = 0; i < user.cart.length; i++) {
                if (user.cart[i].product._id.equals(product._id)) {
                    isProductFound = true;
                    user.cart[i].quantity += 1; 
                    break; 
                }
            }

            // Add product if not found in cart
            if (!isProductFound) {
                user.cart.push({ product, quantity: 1 });
            }
        }

        user = await user.save();
        res.status(200).json(user);
        
    } catch (error) {
        res.status(500).json({
            error: error.message,
            success: false
        });
    }
});

//remove from cart
userRouter.delete('/api/remove-from-cart/:id', auth, async (req, res) => {
    try {
        const { id } = req.params;
        let user = await User.findById(req.user);
        
        // Find the cart item by product id
        const cartItemIndex = user.cart.findIndex(item => 
            item.product._id.toString() === id
        );

        if (cartItemIndex > -1) {
            if (user.cart[cartItemIndex].quantity == 1) {
                user.cart.splice(cartItemIndex, 1);
            } else {
                user.cart[cartItemIndex].quantity -= 1;
            }
        }
        
        user = await user.save();
        res.status(200).json(user);
    } catch (e) {
        res.status(500).json({
            error: e.message,
            success: false
        });
    }
});
module.exports = userRouter;