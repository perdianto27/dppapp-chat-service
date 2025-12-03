const express = require('express');
const Router = express.Router();

const weather = require('./WeatherRoute');

Router.use('/weather', weather);

module.exports = Router;