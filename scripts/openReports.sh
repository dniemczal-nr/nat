#!/bin/bash
BROWSER=$1
if [ -z ${BROWSER} ] || [ "$BROWSER" = "chrome" ]; then
google-chrome ./target/masterthought/cucumber-reports/cucumber-html-reports/overview-tags.html
elif [ "$BROWSER" = "firefox" ]; then
firefox ./target/masterthought/cucumber-reports/cucumber-html-reports/overview-tags.html
else
echo "Bad option provided, please use chrome of firefox as parameter."
echo "Example \$ ./scripts/openReports.sh firefox"
fi
