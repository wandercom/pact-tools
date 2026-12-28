FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY . /usr/share/nginx/html
# Files keep the mode they had on the computer that builds the image; nginx needs to read them.
RUN chmod -R a+rX /usr/share/nginx/html
EXPOSE 8080
