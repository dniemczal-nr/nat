package com.util;

import com.frameworkium.core.ui.driver.drivers.ChromeImpl;
import org.openqa.selenium.Capabilities;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.remote.RemoteWebDriver;
import org.openqa.selenium.remote.CommandExecutor;
import org.openqa.selenium.remote.Command;
import org.openqa.selenium.remote.SessionId;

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

        Map<String, Object> prefs = new HashMap<>();
        prefs.put("download.default_directory", Constants.sDownloadDirectory.toString());
        prefs.put("download.prompt_for_download", false);
        prefs.put("download.directory_upgrade", true);
        prefs.put("plugins.always_open_pdf_externally", true);
        chromeOptions.setExperimentalOption("prefs", prefs);
        System.out.println("DOWNLOAD DIRECTORY USED: " + Constants.sDownloadDirectory);
        return chromeOptions;
    }

    @Override
    public WebDriver getWebDriver(Capabilities capabilities) {
        WebDriver driver = super.getWebDriver(capabilities);
        enableHeadlessDownloads(driver);
        return driver;
    }

    private void enableHeadlessDownloads(WebDriver driver) {
        try {
            Map<String, Object> params = new HashMap<>();
            params.put("cmd", "Page.setDownloadBehavior");
            Map<String, Object> cmdParams = new HashMap<>();
            cmdParams.put("behavior", "allow");
            cmdParams.put("downloadPath", Constants.sDownloadDirectory.toString());
            params.put("params", cmdParams);

            RemoteWebDriver remoteDriver = (RemoteWebDriver) driver;
            SessionId sessionId = remoteDriver.getSessionId();
            CommandExecutor executor = remoteDriver.getCommandExecutor();
            executor.execute(new Command(sessionId, "executeCdpCommand", params));

            System.out.println("Enabled downloads for headless Chrome");
        } catch (Exception e) {
            System.err.println("Failed to enable downloads: " + e.getMessage());
        }
    }
}