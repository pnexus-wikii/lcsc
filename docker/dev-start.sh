#!/bin/sh
set -eu
cd /var/www/html
export LCSC_LOCAL_GATEWAY="$(ip -4 route show default | awk 'NR==1 {print $3}')"
# Source paths are bind mounts. Only seed writable runtime directories and dependencies.
if [ ! -f .lcsc-bootstrap ]; then
    mkdir -p uploads/import uploads/thumbs backups updates vendor
    cp -a /opt/lcsc/vendor/. vendor/
    cp /opt/lcsc/uploads/.htaccess uploads/
    cp /opt/lcsc/updates/.htaccess updates/
    chown -R www-data:www-data uploads backups updates
    touch .lcsc-bootstrap
fi
chown www-data:www-data .
exec /usr/local/bin/lcsc-entrypoint
