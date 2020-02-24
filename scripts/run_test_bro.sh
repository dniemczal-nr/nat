#!/bin/bash
echo "<< Starting Tests >>"
TAGS=$1
ITERATE=$2
MVN_TEST=mvn
if [ -z ${ITERATE} ]; then
ITERATE=1;
fi
for ((i=1;i<=ITERATE;i++)); do
if [ -z ${TAGS} ]; then
echo 'Please provide tag with script for test example: sudo ./run_test_bro.sh @SanityTest';
echo " << Starting @Permission_PNC due no tag been passed"
$MVN_TEST -o clean verify -Dtags="@Sanity_PNC" -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true;
else 
echo "Run with tag passed $TAGS"
$MVN_TEST -o clean verify -Dtags=$TAGS -Dbrowser=chrome -DcustomBrowserImpl=com.util.ChromeOptionsImpl -Dmaximise=true;
fi
done
echo "<< Tests End >>"
