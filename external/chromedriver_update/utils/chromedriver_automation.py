#!/usr/bin/python3

import os
import re
import requests
from zipfile import ZipFile
import subprocess

def get_chrome_version():
    try:
        info_plist_path = "/Applications/Google Chrome.app/Contents/Info"
        output = subprocess.run(['defaults', 'read', info_plist_path, 'KSVersion'], capture_output=True, text=True)
        version = output.stdout.strip()
        return version
    except Exception as e:
        print(f"Error getting chrome version: {e}")
        return None

def get_chromedriver_version(driver_path="../../../chromedriver"):
    try:
        output = os.popen(f'"{driver_path}" --version').read()
        version = re.search(r'(\d+\.\d+\.\d+\.\d+)', output).group(1)
        return version
    except Exception as e:
        print(f"Error getting ChromeDriver version: {e}")
        return None

def download_chromedriver(version):
        url = f'https://storage.googleapis.com/chrome-for-testing-public/{version}/mac-arm64/chromedriver-mac-arm64.zip'
        response = requests.get(url)
        open('chromedriver.zip', 'wb').write(response.content)
        with ZipFile('chromedriver.zip', 'r') as zip:
            zip.extractall()

def main():
    chromeversion = get_chrome_version()
    chromedriverversion = get_chromedriver_version()

    if chromeversion != chromedriverversion:
          download_chromedriver(chromeversion)
          print(f"Update complete. Current Version: {chromeversion}")
    else:
         print ("Up to date")

if __name__ == "__main__":
     main()



