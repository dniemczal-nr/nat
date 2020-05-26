package com.util;

import com.frameworkium.core.ui.driver.drivers.ChromeImpl;
import org.openqa.selenium.Capabilities;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeOptions;

public class ChromeOptionsImpl extends ChromeImpl {

    @Override
    public ChromeOptions getCapabilities() {
        ChromeOptions chromeOptions = super.getCapabilities();
        chromeOptions.setExperimentalOption("useAutomationExtension", false);
        chromeOptions.addArguments("disable-infobars");
        chromeOptions.addArguments("window-size=1920,1080");
        if (Config.getHeadlessMode() != null || Config.getGridUrl() != null) {
            System.out.println("We are going to change scale factor");
            chromeOptions.addArguments("force-device-scale-factor=0.5");
            chromeOptions.addArguments("high-dpi-support=0.5");
        }
        chromeOptions.addArguments("--no-proxy-server");
        return chromeOptions;
    }

    @Override
    public WebDriver getWebDriver(Capabilities capabilities) {
        return super.getWebDriver(capabilities);
    }
}