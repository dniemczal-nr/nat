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
        if (System.getProperty("headless") != null) {
            chromeOptions.addArguments("--headless");
        }
        //        chromeOptions.addArguments("--headless");
        chromeOptions.setExperimentalOption("useAutomationExtension", false);
        chromeOptions.addArguments("disable-infobars");
        chromeOptions.addArguments("--force-device-scale-factor=1");
        chromeOptions.addArguments("--high-dpi-support=0.5");
        chromeOptions.addArguments("--window-size=2880,1200");
        chromeOptions.addArguments("--remote-debugging-port=9222");
        chromeOptions.addArguments("ignore-certificate-errors");
        chromeOptions.addArguments("--disable-search-engine-choice-screen");
        return chromeOptions;
    }

    @Override
    public WebDriver getWebDriver(Capabilities capabilities) {
        return super.getWebDriver(capabilities);
    }
}
