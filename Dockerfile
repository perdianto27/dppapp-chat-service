FROM node:22.12.0

# Set workdir
WORKDIR /app

# Salin dan install dependencies
COPY package*.json ./
RUN npm install

# Salin seluruh project (termasuk .env jika tidak pakai env_file)
COPY . .

# Jalankan di port 3000
EXPOSE 3000

# Start aplikasi
CMD ["npm", "start"]