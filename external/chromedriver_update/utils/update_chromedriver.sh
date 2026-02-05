#!/bin/bash
echo "starting update_chromedriver"

is_up_to_date=$(venv/bin/python3 chromedriver_automation.py)
echo $is_up_to_date

if [[ $is_up_to_date == *"Up to date"* ]]; then
    echo $(date) >> update_chromedriver.log
    echo "Chromedriver is up to date" >> update_chromedriver.log
else
    echo $(date) >> update_chromedriver.log
    echo "fetched updated chromedriver!" >> update_chromedriver.log
    chmod +x chromedriver-mac-arm64/chromedriver
    mv chromedriver-mac-arm64/chromedriver ../../../
    echo "$pwd" >> update_chromedriver.log

    rm ./chromedriver.zip
fi

