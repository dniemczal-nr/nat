package com.netreveal.glue;

import com.netreveal.support.DatabaseConnection;
import cucumber.api.Scenario;
import cucumber.api.java.After;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;
import org.testng.annotations.AfterSuite;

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
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @AfterSuite
    public void closePool() {
        System.out.println("Prepare to close pool");
        if (!DatabaseConnection.getDataSource().isClosed()) {
            System.out.println("Closing pool!");
            DatabaseConnection.getDataSource().close();
        }
    }
}