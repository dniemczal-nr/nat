package com.netreveal.glue;

import cucumber.api.Scenario;
import cucumber.api.java.After;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;

import static com.frameworkium.core.ui.UITestLifecycle.get;

public class Hooks {

    @After
    public void embedScreenshot(Scenario scenario) {
        if (scenario.isFailed()) {
            try {
                byte[] screenshot = ((TakesScreenshot) get().getWebDriver())
                        .getScreenshotAs(OutputType.BYTES);
                scenario.embed(screenshot, "image/png");
                byte[] source = get().getWebDriver().getPageSource().getBytes();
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