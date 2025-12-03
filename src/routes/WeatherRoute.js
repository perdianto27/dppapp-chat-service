const express = require('express');
const Router = express.Router();

const weather = require('../controller/WeatherController');

Router.get("/current", weather.getCurrentWeather);
Router.get("/history", weather.getWeatherHistory);

module.exports = Router;