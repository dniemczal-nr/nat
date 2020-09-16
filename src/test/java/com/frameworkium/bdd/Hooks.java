package com.frameworkium.bdd;

import io.cucumber.core.api.Scenario;
import io.cucumber.java.Before;
import io.qameta.allure.Attachment;
import org.junit.jupiter.api.AfterAll;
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

    @AfterAll
    public void embedScreenshot(Scenario scenario) {
        if (scenario.isFailed()) {
            try {
                byte[] screenshot = ((TakesScreenshot) get().getWebDriver())
                        .getScreenshotAs(OutputType.BYTES);
                saveScreenshot(screenshot);
                byte[] source = get().getWebDriver().getPageSource().getBytes();
                saveHtml(source);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

    @Attachment(value = "Page screenshot", type = "image/png")
    private byte[] saveScreenshot(byte[] screenShot) {
        return screenShot;
    }

    @Attachment(value = "Page HTML", fileExtension = "html", type = "text/html")
    private byte[] saveHtml(byte[] pageHtml) {
        return pageHtml;
    }
}