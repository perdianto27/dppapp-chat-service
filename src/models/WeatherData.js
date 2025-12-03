module.exports = (sequelize, DataTypes) => {
  const WeatherData = sequelize.define('WeatherData', {
    id: {
      type: DataTypes.INTEGER,
      primaryKey: true,
      autoIncrement: true
    },
    city: {
      type: DataTypes.STRING(100),
      allowNull: false
    },
    temperature: {
      type: DataTypes.FLOAT,
      allowNull: true
    },
    weather_desc: {
      type: DataTypes.TEXT,
      allowNull: true
    },
    collected_at: {
      type: DataTypes.DATE,
      allowNull: false,
      defaultValue: sequelize.literal('CURRENT_TIMESTAMP')
    }
  }, {
    tableName: 'weather_data',
    timestamps: false
  });

  return WeatherData;
};