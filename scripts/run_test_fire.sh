#!/bin/bash
echo "<< Starting Tests >>"
TAGS=$1
ITERATE=$2
if [ -z ${ITERATE} ]; then
ITERATE=1;
fi
for ((i=1;i<=ITERATE;i++)); do
if [ -z ${TAGS} ]; then
echo 'Please provide tag with script for test example: sudo ./run_test_bro.sh @SanityTest';
echo " << Starting @Permission_PNC due no tag been passed"
# -Dbrowser=firefox -DcustomBrowserImpl=com.util.FirefoxOptionsImpl -Dmaximise=true
export $(dbus-launch)
export NSS_USE_SHARED_DB=ENABLE
$MVN_TEST -o clean verify -Dtags="@Sanity_PNC";
else 
echo "Run with tag passed $TAGS"
export $(dbus-launch)
export NSS_USE_SHARED_DB=ENABLE
$MVN_TEST -o clean verify -Dbrowser=firefox -DcustomBrowserImpl=com.util.FirefoxOptionsImpl -Dtags=$TAGS -Dmaximise=true;
fi
done
echo "<< Tests End >>"
