const app = require('express').Router();
const servicemodel = require('../model/service.modal');
const usermodel = require('../model/user.modal');

app.post('/registerservice', async (req, res, next) => {
    try{
        const {number,title,des,price,status,type} = req.body;
        const creteuser = new servicemodel({number,title,des,price,status,type});
        await creteuser.save();
        res.json({status:true,message:"service registered Sucessfully"});
    } catch (e){
        console.log(e)
        res.json({status:false,message:"server error controller register"});
    }
});

app.post('/getservice', async (req, res, next) => {
    try{
        const numberdata = await servicemodel.find();
        const combinedData = [];
            for (const item of numberdata) {
                if (item.number !== undefined) {
                    const userdata = await usermodel.find({number:item.number});
                    combinedData.push({ number: item, user: userdata });
                }
            }
        res.status(200).json({data:combinedData});       
    } catch (e){
        console.log(e)
        res.json({data:[]});
    }
});

app.post('/getservices', async (req, res, next) => {
    try{
        const {number} = req.body;
        const user = await servicemodel.find({number:number});
        res.status(200).json({data:user});       
    } catch (e){
        console.log(e)
        res.json({data:[]});
    }
});

app.post('/getoneservice', async (req, res, next) => {
    try{
        const {id} = req.body;
        const user = await servicemodel.findById(id);
        res.status(200).json({data:user});       
    } catch (e){
        console.log(e)
        res.json({data:[]});
    }
});

app.post('/updatedservice', async (req, res, next) => {
    try{
        const {number,title,des,price} = req.body;
        const user = await servicemodel.findByIdAndUpdate(number,
            { $set: {title:title,des:des,price:price}});
        res.status(200).json({data:user});       
    } catch (e){
        console.log(e)
        res.json({data:[]});
    }
});

app.post('/changeservicestatus', async (req, res, next) => {
    try{
        const {id,status} = req.body;
        const user = await servicemodel.findByIdAndUpdate(id,
            { $set: {status:status}});
        res.status(200).json({status:true});       
    } catch (e){
        console.log(e)
        res.json({status:false});
    }
});

app.post('/deleteservice', async (req, res, next) => {
    try{
        const {id} = req.body;
        const user = await servicemodel.findByIdAndDelete(id);
        res.status(200).json({data:user});       
    } catch (e){
        console.log(e)
        res.json({data:[]});
    }
});

module.exports = app;
