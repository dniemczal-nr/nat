package com.util;

import com.frameworkium.core.ui.driver.drivers.FirefoxImpl;
import org.openqa.selenium.Capabilities;
import org.openqa.selenium.UnexpectedAlertBehaviour;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.firefox.FirefoxDriver;
import org.openqa.selenium.firefox.FirefoxOptions;
import org.openqa.selenium.firefox.FirefoxProfile;

public class FirefoxOptionsImpl extends FirefoxImpl {

    @Override
    public FirefoxOptions getCapabilities() {
        FirefoxOptions firefoxOptions = super.getCapabilities();
        firefoxOptions.addArguments("--width=1920");
        firefoxOptions.addArguments("--height=1080");
        firefoxOptions.addArguments("-safe-mode");
        FirefoxProfile profile = new FirefoxProfile();
        profile.setPreference("browser.download.dir", "/home/" + System.getProperty("user.name") + "/");
        profile.setPreference("browser.helperApps.neverAsk.saveToDisk", "*");
        profile.setPreference("browser.download.foldeListr", 2);
        profile.setPreference("browser.download.panel.shown", false);
        firefoxOptions.setCapability(FirefoxDriver.PROFILE, profile);
        firefoxOptions.setUnhandledPromptBehaviour(UnexpectedAlertBehaviour.ACCEPT);
        return firefoxOptions;
    }

    @Override
    public WebDriver getWebDriver(Capabilities capabilities) {
        return super.getWebDriver(capabilities);
    }

}
