const { ChatMessage } = require('../models');

function chatHandler(io) {
  const onlineUsers = new Map(); // socket.id -> username

  io.on('connection', (socket) => {
    console.log('🟢 Client connected:', socket.id);

    // User join
    socket.on('join', ({ username }) => {
      socket.username = username;
      onlineUsers.set(socket.id, username);
      console.log(`${username} joined`);
    });

    // Broadcast message
    socket.on('broadcast_message', async ({ message }) => {
      try {
        await ChatMessage.create({
          username: socket.username,
          message,
          channel_type: 'broadcast',
        });

        io.emit('broadcast', {
          username: socket.username,
          message,
        });
      } catch (err) {
        console.error('❌ Error saving broadcast:', err.message);
      }
    });

    // Private message
    socket.on('private_message', async ({ to, message }) => {
      for (const [id, name] of onlineUsers.entries()) {
        if (name === to) {
          io.to(id).emit('private', {
            from: socket.username,
            message,
          });

          // Simpan ke DB
          await ChatMessage.create({
            username: socket.username,
            message,
            channel_type: 'private',
            channel_name: to,
          });
        }
      }
    });

    // Group chat
    socket.on('join_group', ({ group }) => {
      socket.join(group);
      console.log(`${socket.username} joined group ${group}`);
    });

    socket.on('group_message', async ({ group, message }) => {
      try {
        await ChatMessage.create({
          username: socket.username,
          message,
          channel_type: 'group',
          channel_name: group,
        });

        io.to(group).emit('group', {
          group,
          from: socket.username,
          message,
        });
      } catch (err) {
        console.error('❌ Error saving group message:', err.message);
      }
    });

    // Disconnect
    socket.on('disconnect', () => {
      console.log(`🔴 ${socket.username || 'User'} disconnected`);
      onlineUsers.delete(socket.id);
    });
  });
}

module.exports = { chatHandler };