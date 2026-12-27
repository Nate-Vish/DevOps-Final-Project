#!/bin/sh
# Copy the app into Tomcat as webapps/nathan-anita-or-leonid. Tomcat picks up the change by itself within seconds.
# Usage: scripts/deploy.sh /path/to/apache-tomcat-8.5.100   (or set CATALINA_HOME)
# Jenkins runs this same script in phase 2, so a manual deploy and a pipeline deploy are identical.
set -eu
TOMCAT="${1:-${CATALINA_HOME:-}}"
APP_NAME="nathan-anita-or-leonid"
REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"

if [ -z "$TOMCAT" ] || [ ! -d "$TOMCAT/webapps" ]; then
  echo "Usage: $0 /path/to/apache-tomcat-8.5.100 (no webapps folder found at '${TOMCAT}')" >&2
  exit 1
fi

TARGET="$TOMCAT/webapps/$APP_NAME"
rm -rf "$TARGET"
cp -R "$REPO_DIR/app" "$TARGET"
echo "Deployed to $TARGET"
echo "Open http://localhost:8080/$APP_NAME/"
