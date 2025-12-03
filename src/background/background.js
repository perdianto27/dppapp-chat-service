const axios = require("axios");
const { WeatherData } = require("../models");

async function saveWeather() {
  try {
    const LAT = -6.2088;
    const LON = 106.8456;
    const city = "Jakarta";
    const hourly = "temperature_2m";

    const response = await axios.get(
      `${process.env.BASE_URL_API_METEO}/v1/forecast?latitude=${LAT}&longitude=${LON}&hourly=${hourly}`,
      { headers: { accept: "application/json" } }
    );

    const hourlyData = response.data.hourly;

    if (!hourlyData || !hourlyData.time || !hourlyData.temperature_2m) {
      console.log("⚠️ Data tidak lengkap dari API");
      return;
    }

    const records = hourlyData.time.map((t, index) => ({
      city,
      temperature: hourlyData.temperature_2m[index],
      weather_desc: `The temperature in ${city} at ${t} was ${hourlyData.temperature_2m[index]}°C.`,
    }));

    await WeatherData.bulkCreate(records);

    console.log(`✅ ${records.length} data weather berhasil disimpan:`, new Date().toISOString());

  } catch (err) {
    console.error("❌ Gagal fetch/simpan data:", err.message);
  }
}

module.exports = { saveWeather };