
# Step 1: Select base image
FROM nginx:alpine

# Step 2: Copy HTML into container
COPY index.html /usr/share/nginx/html/

# Step 3: Copy CSS into container
COPY style.css /usr/share/nginx/html/

# Step 4: Document container port
EXPOSE 80

# Step 5: Start Nginx
CMD ["nginx", "-g", "daemon off;"]

