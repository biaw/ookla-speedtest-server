FROM alpine@sha256:5cae533270ab7301a6d13ec3c452b0c9e5b5072dd042cd66a03b3d870b7ee0f1 AS downloader
RUN apk add --no-cache curl

WORKDIR /tmp
RUN curl -O http://install.speedtest.net/ooklaserver/ooklaserver.sh


FROM frolvlad/alpine-glibc@sha256:7b611ed24f54752b5808541cea65d50dc14dba108d7a780cda1d5edcc13f69e9 AS runner

WORKDIR /opt/ookla
COPY --from=downloader /tmp/ooklaserver.sh .
RUN chmod +x ooklaserver.sh && ./ooklaserver.sh install -f

ENTRYPOINT [ "/opt/ookla/OoklaServer" ]
CMD ["start"]
