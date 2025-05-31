const wishlist = require('../model/wishlist.modal');
const app = require('express').Router();

app.post('/registerwishlist', async (req, res, next) => {
    try {
      const { uid, sid} = req.body;
      const newChat = new wishlist({ uid, sid});
      await newChat.save();
      res.status(200).json({ status: true });
    } catch (error) {
      console.error(error);
      res.status(500).json({ status: false });
    }
});

app.post('/allwishlistbyuid', async (req, res, next) => {
    try {
        const {uid} = req.body;
      const user = await wishlist.find({uid});
      res.status(200).json({ status:true ,data:user});
    } catch (error) {
      console.log(error);
      res.status(500).json({ status:false,data:[] });
    }
});

app.post('/deletewishlist', async (req, res, next) => {
  try{
      const {id} = req.body;
      const user = await wishlist.findByIdAndDelete(id);
      res.status(200).json({data:user});       
  } catch (e){
      console.log(e)
      res.json({data:[]});
  }
});


module.exports = app;