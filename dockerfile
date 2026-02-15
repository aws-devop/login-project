# Use official Node image
FROM node:20-alpine

# Set working directory
WORKDIR /my-app

# Copy package files first (for layer caching)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy rest of project files
COPY . .

# Expose app port (change if different)
EXPOSE 5173

# Start application
CMD ["npm", "run dev"]
