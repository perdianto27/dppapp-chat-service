const express = require('express');
const dotenv = require('dotenv');
const cors = require('cors');
const cron = require('node-cron');
const http = require('http');
const { Server } = require('socket.io');
const path = require('path');

const Logger = require('./helpers/logger');
const background = require('./background/background');
const routes = require('./routes');
const { chatHandler } = require('./services/socket'); 

const isProduction = process.env.NODE_ENV === 'production';
const port = process.env.PORT || 3000;

dotenv.config();

const app = express();
const server = http.createServer(app); // Socket.io butuh HTTP server
const io = new Server(server, {
  cors: { origin: '*' },
});

// Middleware
app.use(express.json());
app.use(express.urlencoded({ extended: true }));
app.use(cors());
app.use(Logger.httpLogger);

app.use(express.static(path.join(__dirname, '../public')));

// Swagger + Redoc (hanya jika bukan production)
require('./middlewares/swagger')(app, isProduction);

// Routes
app.use(routes);

// Jalankan handler untuk Socket.io
chatHandler(io);

const cronSchedule = process.env.CRON_SCHEDULE || "0 0 * * *";
cron.schedule(cronSchedule, () => {
  const today = new Date();
  const date = today.toISOString().split('T')[0];

  Logger.log(['Info'], `Cron jalan: ${new Date().toISOString()}`);

  background.saveWeather();
});

server.listen(port, () => {
  Logger.log(['Info'], `Server started on port ${port}`);
});