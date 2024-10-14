FROM alpine:3.20

RUN addgroup -g 1000 -S gobmx && adduser -u 1000 -S pjp -G gobmx

USER pjp:gobmx
WORKDIR /opt/pjp

COPY vols/themes themes
COPY vols/kc-data/*.json realm/