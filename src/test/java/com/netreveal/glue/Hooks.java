package com.netreveal.glue;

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
                byte[] source = getWebDriver().getPageSource().getBytes();
                scenario.embed(source, "text/html");
                if (!scenario.getSourceTagNames().contains("api")) {
                    StepDefs stepDefs = new StepDefs();
                    stepDefs.iAmOnMainMenu();
                    stepDefs.iLogOut();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}