package com.util;

import com.frameworkium.core.ui.driver.drivers.ChromeImpl;
import org.openqa.selenium.Capabilities;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeOptions;

import java.io.File;
import java.util.HashMap;
import java.util.Map;

public class ChromeOptionsImpl extends ChromeImpl {

    @Override
    public ChromeOptions getCapabilities() {
        Map<String, Object> prefs = new HashMap<String, Object>();
        prefs.put("download.default_directory",  System.getProperty("user.dir") + File.separator + "envFiles"
                + File.separator + "browser"  + File.separator + "tmp" + File.separator + "downloads");
        ChromeOptions chromeOptions = super.getCapabilities();
        chromeOptions.setExperimentalOption("useAutomationExtension", false);
        chromeOptions.setExperimentalOption("prefs", prefs);
        chromeOptions.addArguments("--disable-infobars");
        chromeOptions.addArguments("--no-sandbox");
        chromeOptions.addArguments("--disable-dev-shm-usage");
        chromeOptions.addArguments("--disable-gpu");
        //chromeOptions.addArguments("force-device-scale-factor=0.5");
        //chromeOptions.addArguments("high-dpi-support=0.5");
        chromeOptions.addArguments("--window-size=1920,1080");
        //chromeOptions.addArguments("window-size=800,600");
        return chromeOptions;
    }

    @Override
    public WebDriver getWebDriver(Capabilities capabilities) {
        return super.getWebDriver(capabilities);
    }
}