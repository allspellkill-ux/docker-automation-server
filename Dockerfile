FROM nginx:latest
RUN apt-get update && apt-get install -y curl git cron && rm -rf /var/lib/apt/lists/*
RUN mkdir -p /opt/automation/scripts
COPY nginx.conf /etc/nginx/nginx.conf
COPY automation.sh /opt/automation/scripts/
RUN chmod +x /opt/automation/scripts/automation.sh
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
