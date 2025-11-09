# STEP 1: Use an official Nginx image as the base
# Nginx is a stable and popular web server, which is excellent for serving static HTML files.
FROM nginx:latest

# STEP 2: Remove the default Nginx index.html file
# This is a cleanup step to ensure our files are used instead of the default Nginx placeholder.
RUN rm /usr/share/nginx/html/index.html

# STEP 3: Copy your local HTML files into the Nginx web root directory inside the container
# The /usr/share/nginx/html/ directory is where Nginx looks for web content.
COPY index.html /usr/share/nginx/html/
COPY about.html /usr/share/nginx/html/

# Nginx serves content on port 80 by default. This instruction is documentation, 
# but good practice to show which port the service inside is using.
EXPOSE 80