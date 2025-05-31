const mongoose = require('mongoose');
const db = require('../config/db');

const { Schema } = mongoose;

const wishlistSchema = new Schema({
    uid:{
        type:String,
    },
    sid:{
        type:String,
    },
});

const wishlistModel = db.model('wishlist',wishlistSchema);
module.exports = wishlistModel;
