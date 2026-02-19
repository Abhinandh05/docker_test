FROM node:20-alpine

# Create non-root user
RUN addgroup -S app && adduser -S app -G app

# Create app directory & set ownership
RUN mkdir /app && chown app:app /app

# Set working directory
WORKDIR /app

# Copy package files
COPY --chown=app:app package*.json ./

# Switch to non-root
USER app

# Install dependencies
RUN npm install

# Copy source code
COPY --chown=app:app . .

EXPOSE 5173

CMD ["npm", "run", "dev"]
