# Traefik configuration
entryPoints:
  web:
    address: ":80"
  websecure:
    address: ":443"

providers:
  docker:
    exposedByDefault: false
  file:
    directory: "/opt/traefik/conf.d"
    watch: true

tls:
  certificates:
    - certFile: "/opt/traefik/certs/nextcloud.local.pem"
      keyFile: "/opt/traefik/certs/nextcloud.local-key.pem"
    - certFile: "/opt/traefik/certs/kuma.local.pem"
      keyFile: "/opt/traefik/certs/kuma.local-key.pem"
    - certFile: "/opt/traefik/certs/pihole.local.pem"
      keyFile: "/opt/traefik/certs/pihole.local-key.pem"
    - certFile: "/opt/traefik/certs/traefik.local.pem"
      keyFile: "/opt/traefik/certs/traefik.local-key.pem"
