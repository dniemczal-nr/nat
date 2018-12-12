package com.netreveal.common.glue;

import cucumber.api.Scenario;
import cucumber.api.java.After;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;

import static com.frameworkium.core.ui.tests.BaseUITest.getWebDriver;

public class Hooks {

    @After
    public void embedScreenshot(Scenario scenario) {
        if (scenario.isFailed()) {
            try {
                byte[] screenshot = ((TakesScreenshot) getWebDriver())
                        .getScreenshotAs(OutputType.BYTES);
                scenario.embed(screenshot, "image/png");
                System.out.println("====================================== Taken");
            } catch (Exception e) {
                e.printStackTrace();
                System.out.println("====================================== Error");
            }
        }
        System.out.println("====================================== Done");
    }
}
