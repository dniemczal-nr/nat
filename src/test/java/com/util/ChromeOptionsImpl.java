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
        ChromeOptions chromeOptions = super.getCapabilities();
        chromeOptions.addArguments("--no-sandbox");
        chromeOptions.addArguments("--disable-dev-shm-usage");
        chromeOptions.setExperimentalOption("useAutomationExtension", false);
        chromeOptions.addArguments("disable-infobars");
        chromeOptions.addArguments("ignore-ssl-errors=yes");
        chromeOptions.addArguments("ignore-certificate-errors");
        chromeOptions.addArguments("--force-device-scale-factor=1");
        chromeOptions.addArguments("--high-dpi-support=0.5");
        chromeOptions.addArguments("--window-size=2880,1200");
        chromeOptions.addArguments("--remote-debugging-port=9222");
        String downloadDir = System.getProperty("user.dir")
                + "/artifacts/selenium-download";

        File dir = new File(downloadDir);
        if (!dir.exists()) {
            dir.mkdirs();
        }

        Map<String, Object> prefs = new HashMap<>();
        prefs.put("download.default_directory", dir.getAbsolutePath());
        prefs.put("download.prompt_for_download", false);
        prefs.put("download.directory_upgrade", true);
        prefs.put("safebrowsing.enabled", true);
        prefs.put("profile.default_content_settings.popups", 0);
        prefs.put("plugins.always_open_pdf_externally", true);

        ChromeOptions options = new ChromeOptions();
        options.setExperimentalOption("prefs", prefs);

        options.addArguments("--disable-extensions");
        options.addArguments("--start-maximized");
        return chromeOptions;
    }

    @Override
    public WebDriver getWebDriver(Capabilities capabilities) {
        return super.getWebDriver(capabilities);
    }
}