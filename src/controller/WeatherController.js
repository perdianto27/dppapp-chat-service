const { StatusCodes } = require('http-status-codes');
const moment = require('moment');

const { WeatherData } = require("../models");
const Logger = require('../helpers/logger');

const logName = 'API Weather';

const getCurrentWeather = async (req, res) => {
  try {
    const data = await WeatherData.findOne({
      order: [["collected_at", "DESC"]],
    });

    if (!data) {
      return res.status(StatusCodes.NOT_FOUND).send({
        responseCode: StatusCodes.NOT_FOUND,
        responseDesc: "Data cuaca belum tersedia",
        data: null
      });
    }

    const formattedData = {
      ...data.toJSON(),
      collected_at: moment(data.collected_at).utcOffset(7).format("YYYY-MM-DD HH:mm:ss"),
    };

    return res.status(StatusCodes.OK).send({
      responseCode: StatusCodes.OK,
      responseDesc: "Berhasil mengambil data",
      data: formattedData
    });

  } catch (err) {
    Logger.log([logName, 'GET Current Weather', 'ERROR'], {
      message: `${err}`
    });

    return res.status(StatusCodes.INTERNAL_SERVER_ERROR).send({
      responseCode: StatusCodes.INTERNAL_SERVER_ERROR,
      responseDesc: "Gagal mengambil data"
    });
  }
};

const getWeatherHistory = async (req, res) => {
  try {
    const page = parseInt(req.query.page) || 1;
    const size = parseInt(req.query.size) || 10;
    const offset = (page - 1) * size;

    const { rows, count } = await WeatherData.findAndCountAll({
      limit: size,
      offset,
      order: [["collected_at", "DESC"]],
    });

    return res.status(StatusCodes.OK).send({
      responseCode: StatusCodes.OK,
      responseDesc: "Berhasil mengambil data",
      pagination: {
        page,
        size,
        total_data: count,
        total_pages: Math.ceil(count / size),
      },
      data: rows
    });

  } catch (err) {
    Logger.log([logName, 'GET Weather History', 'ERROR'], {
      message: `${err}`
    });

    return res.status(StatusCodes.INTERNAL_SERVER_ERROR).send({
      responseCode: StatusCodes.INTERNAL_SERVER_ERROR,
      responseDesc: "Gagal mengambil data"
    });
  }
};

module.exports = {
  getCurrentWeather,
  getWeatherHistory
};