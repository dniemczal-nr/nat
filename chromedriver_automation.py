#!/usr/bin/env python3

import os
import re
import sys
import platform
import requests
import subprocess
from zipfile import ZipFile

def get_chrome_version():
    if sys.platform == "win32":
        # --- Windows: Use registry ---
        try:
            import winreg
            reg_path = r"SOFTWARE\Google\Chrome\BLBeacon"
            try:
                key = winreg.OpenKey(winreg.HKEY_CURRENT_USER, reg_path)
                version, _ = winreg.QueryValueEx(key, "version")
                winreg.CloseKey(key)
                return version
            except FileNotFoundError:
                key = winreg.OpenKey(winreg.HKEY_LOCAL_MACHINE, reg_path)
                version, _ = winreg.QueryValueEx(key, "version")
                winreg.CloseKey(key)
                return version
        except Exception as e:
            print("Could not read Chrome version from registry:", e)
            return None
    else:
        print("This script only supports Windows.")
        return None

def get_chromedriver_version(driver_path):
    if not os.path.exists(driver_path):
        print(f"Chromedriver not found at: {driver_path}")
        return None
    try:
        output = subprocess.check_output([driver_path, "--version"], encoding="utf-8")
        match = re.search(r'(\d+\.\d+\.\d+\.\d+)', output)
        if match:
            return match.group(1)
        else:
            print("Could not parse Chromedriver version output!", output)
            return None
    except Exception as e:
        print(f"Error getting ChromeDriver version: {e}")
        return None

def select_chromedriver_url(version):
    urls = {
        'win32': f'https://storage.googleapis.com/chrome-for-testing-public/{version}/win32/chromedriver-win32.zip',
        'win64': f'https://storage.googleapis.com/chrome-for-testing-public/{version}/win64/chromedriver-win64.zip'
    }
    machine = platform.machine().lower()
    if '64' in machine:
        return urls['win64'], 'chromedriver.exe'
    else:
        return urls['win32'], 'chromedriver.exe'

def download_chromedriver(version, driver_path):
    url, driver_name = select_chromedriver_url(version)
    print("Downloading Chromedriver from:", url)
    response = requests.get(url)
    if response.status_code != 200:
        print("Failed to download Chromedriver, status:", response.status_code)
        return
    zip_path = os.path.join(os.path.dirname(driver_path), "chromedriver.zip")
    with open(zip_path, "wb") as f:
        f.write(response.content)
    with ZipFile(zip_path, "r") as zip_file:
        # Extract the correct driver and move it to expected location
        for file_info in zip_file.infolist():
            if file_info.filename.endswith(driver_name):
                zip_file.extract(file_info, os.path.dirname(driver_path))
                source = os.path.join(os.path.dirname(driver_path), file_info.filename)
                os.replace(source, driver_path)
                break
    os.remove(zip_path)
    print(f"Chromedriver {version} downloaded and installed at {driver_path}")

def main():
    # Only run on Windows
    if platform.system() != "Windows":
        print("This script only works on Windows.")
        return

    # Set chromedriver path for Windows
    driverpath = r"c:\GIT\SNB\beast\chromedriver.exe"

    chromeversion = get_chrome_version()
    chromedriverversion = get_chromedriver_version(driverpath)

    print("Chrome version detected:", chromeversion)
    print("ChromeDriver version detected:", chromedriverversion)

    if not chromeversion:
        print("Could not determine Chrome version. Cannot continue.")
        return

    if chromeversion != chromedriverversion:
        print("Updating Chromedriver...")
        download_chromedriver(chromeversion, driverpath)
        print(f"Update complete. Current Version: {chromeversion}")
    else:
        print("Up to date")

if __name__ == "__main__":
    main()