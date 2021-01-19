package com.util;

import com.frameworkium.core.ui.driver.drivers.ChromeImpl;
import org.openqa.selenium.Capabilities;
import org.openqa.selenium.Dimension;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeOptions;

import java.io.File;
import java.util.HashMap;

import static com.frameworkium.core.ui.UITestLifecycle.get;

public class ChromeOptionsImpl extends ChromeImpl {

    @Override
    public ChromeOptions getCapabilities() {
        HashMap<String, Object> chromePrefs = new HashMap<String, Object>();
        chromePrefs.put("profile.default_content_settings.popups", 0);
        chromePrefs.put("download.default_directory", System.getProperty("user.dir") + File.separator
                + "externalFiles" + File.separator + "downloadFiles");

        ChromeOptions chromeOptions = super.getCapabilities();
        chromeOptions.addArguments("--no-sandbox");
        chromeOptions.addArguments("--disable-dev-shm-usage");
        chromeOptions.setExperimentalOption("useAutomationExtension", false);
        chromeOptions.addArguments("disable-infobars");
        chromeOptions.addArguments("--force-device-scale-factor=0.5");
        chromeOptions.addArguments("--high-dpi-support=0.5");
        chromeOptions.addArguments("--window-size=1080,1200");
        chromeOptions.addArguments("--remote-debugging-port=9222");
        return chromeOptions;
    }


    @Override
    public WebDriver getWebDriver(Capabilities capabilities) {
        Dimension dimension = new Dimension(1920, 1080);
        get().getWebDriver().manage().window().setSize(dimension);
        return super.getWebDriver(capabilities);
    }
}