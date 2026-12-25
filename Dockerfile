FROM nginx:alpine

COPY index.html rural-virtual-labs.html style.css content.js script.js auth-config.js favicon.svg robots.txt scisphere-logo.png virtual-labs-logo.jpg virtual-labs-mark.jpg /usr/share/nginx/html/

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1/ || exit 1
