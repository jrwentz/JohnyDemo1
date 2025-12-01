# Use nginx alpine image for a lightweight web server
FROM nginx:alpine

# Copy static website files to nginx html directory
COPY public/ /usr/share/nginx/html/

# Copy custom nginx configuration (optional)
# COPY nginx.conf /etc/nginx/nginx.conf

# Expose port 80
EXPOSE 80

# nginx runs in the foreground by default in the official image
# No need to specify CMD as the base image already has it
