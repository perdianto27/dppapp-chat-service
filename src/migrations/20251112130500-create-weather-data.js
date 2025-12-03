module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('weather_data', {
      id: {
        type: Sequelize.INTEGER,
        primaryKey: true,
        autoIncrement: true,
        allowNull: false,
      },
      city: {
        type: Sequelize.STRING(100),
        allowNull: false,
      },
      temperature: {
        type: Sequelize.FLOAT,
      },
      weather_desc: {
        type: Sequelize.TEXT,
      },
      collected_at: {
        type: Sequelize.DATE,
        defaultValue: Sequelize.literal('NOW()'),
      },
    });

    await queryInterface.addIndex('weather_data', ['city', 'collected_at'], {
      name: 'idx_weather_city_collectedat',
    });
  },

  async down(queryInterface, Sequelize) {
    await queryInterface.dropTable('weather_data');
  },
};