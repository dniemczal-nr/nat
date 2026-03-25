package com.util;

import com.frameworkium.core.ui.driver.drivers.ChromeImpl;
import org.openqa.selenium.Capabilities;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeOptions;

public class ChromeOptionsImpl extends ChromeImpl {

    @Override
    public ChromeOptions getCapabilities() {
        ChromeOptions chromeOptions = super.getCapabilities();

        chromeOptions.addArguments("--no-sandbox");
        chromeOptions.addArguments("--disable-dev-shm-usage");
        chromeOptions.setExperimentalOption("useAutomationExtension", false);
        chromeOptions.addArguments("--disable-infobars");
        chromeOptions.addArguments("--ignore-certificate-errors"); // SSL
        chromeOptions.addArguments("--disable-popup-blocking");
        chromeOptions.addArguments("--force-device-scale-factor=1");
        chromeOptions.addArguments("--high-dpi-support=0.5");
        chromeOptions.addArguments("--window-size=2880,1200");
        chromeOptions.addArguments("--remote-debugging-port=9222");
        chromeOptions.addArguments("--disable-features=IsolateOrigins,site-per-process");
        chromeOptions.addArguments("--disable-site-isolation-trials");
        chromeOptions.addArguments("--disable-web-security");

        return chromeOptions;
    }

    @Override
    public WebDriver getWebDriver(Capabilities capabilities) {
        return super.getWebDriver(capabilities);
    }
}