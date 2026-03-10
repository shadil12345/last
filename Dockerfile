# Use Node.js base image
FROM node:20-bookworm-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    ffmpeg \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Install yt-dlp
RUN curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /usr/local/bin/yt-dlp \
    && chmod a+rx /usr/local/bin/yt-dlp

# Set working directory
WORKDIR /app

# Copy EVERYTHING
COPY . .

# Install EVERYTHING using Workspaces (very robust)
RUN npm install

# Build the client
RUN npm run build --workspace client

# Expose port
EXPOSE 5000

# Set production env
ENV PORT=5000
ENV NODE_ENV=production

# Start the server using the workspace script or direct path
CMD ["node", "server/server.js"]
