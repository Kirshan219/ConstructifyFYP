const express = require("express");
const bodyParser = require("body-parser")
const UserRoute = require("./routers/user.route");
const serviceRoute = require("./routers/service.route");
const chatRoute = require("./routers/chat.route");
const bookinRoute = require("./routers/booking.route");
const ratingRoute = require("./routers/rating.route");
const wishlistRoute = require("./routers/wishlist.route");

const app = express();
app.use(bodyParser.json());
app.use("/",UserRoute);
app.use("/",serviceRoute);
app.use("/",chatRoute);
app.use("/",bookinRoute);
app.use("/",ratingRoute);
app.use("/",wishlistRoute);

module.exports = app;
