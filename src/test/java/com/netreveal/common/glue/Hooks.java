package com.netreveal.common.glue;

import cucumber.api.Scenario;
import cucumber.api.java.After;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;
import org.openqa.selenium.remote.Augmenter;

import static com.frameworkium.core.ui.tests.BaseUITest.getWebDriver;

public class Hooks {
    @After(order = 1)
    public void embedScreenshot(Scenario scenario) {
        if (scenario.isFailed()) {
            try {
                byte[] screenshot = ((TakesScreenshot) new Augmenter().augment(getWebDriver()))
                        .getScreenshotAs(OutputType.BYTES);
                scenario.embed(screenshot, "image/png");
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @After(order = 0)
    public void exitDriver() {
        new Augmenter().augment(getWebDriver()).quit();
    }
}
