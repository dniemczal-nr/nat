package com.netreveal.glue;

import cucumber.api.Scenario;
import cucumber.api.java.After;
import cucumber.api.java.Before;
import io.qameta.allure.Attachment;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;

import static com.frameworkium.core.ui.UITestLifecycle.get;

public class Hooks {

    @Before
    public void before(Scenario scenario) {
        System.out.println("------------------------------");
        System.out.println("Starting - " + scenario.getName());
        System.out.println("------------------------------");
    }

    @After
    public void embedScreenshot(Scenario scenario) {
        if (scenario.isFailed()) {
            try {
                byte[] screenshot = ((TakesScreenshot) get().getWebDriver())
                        .getScreenshotAs(OutputType.BYTES);
                scenario.embed(screenshot, "image/png");
                saveScreenshot(screenshot);
                byte[] source = get().getWebDriver().getPageSource().getBytes();
                scenario.embed(source, "text/html");
                saveHtml(get().getWebDriver().getPageSource());
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Attachment(value = "Page screenshot", type = "image/png")
    private byte[] saveScreenshot(byte[] screenShot) {
        return screenShot;
    }

    @Attachment(value = "Page HTML", type = "text/html")
    private String saveHtml(String pageHtml) {
        return pageHtml;
    }
}