module.exports = {
  async up(queryInterface, Sequelize) {
    await queryInterface.createTable('chat_messages', {
      id: {
        type: Sequelize.INTEGER,
        primaryKey: true,
        autoIncrement: true,
        allowNull: false,
      },
      username: {
        type: Sequelize.STRING(100),
      },
      message: {
        type: Sequelize.TEXT,
      },
      channel_type: {
        type: Sequelize.STRING(20),
        allowNull: false,
        defaultValue: 'broadcast',
      },
      channel_name: {
        type: Sequelize.STRING(100),
        allowNull: true,
      },
      sent_at: {
        type: Sequelize.DATE,
        defaultValue: Sequelize.literal('NOW()'),
      },
    });
  },

  async down(queryInterface, Sequelize) {
    await queryInterface.dropTable('chat_messages');
  },
};