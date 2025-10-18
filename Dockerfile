# Starte mit dem Basis-Image von MariaDB
FROM linuxserver/mariadb:11.4.8

# Installiere dcron (Cron Daemon für Alpine)
RUN apk update && \
    apk add --no-cache dcron && \
    apk cache clean

# Optional: Kopiere eigene Cron Jobs (falls gewünscht)
# COPY ./my-cron-jobs /etc/crontabs/my-cron-jobs
# RUN chmod 0644 /etc/crontabs/my-cron-jobs

# Starte den Cron-Dienst und den MariaDB-Dienst
ENTRYPOINT ["/bin/sh", "-c", "crond && /init"]
