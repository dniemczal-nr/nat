package com.frameworkium.bdd;

import io.cucumber.plugin.ConcurrentEventListener;
import io.cucumber.plugin.event.EventPublisher;
import io.cucumber.plugin.event.Status;
import io.cucumber.plugin.event.TestStepFinished;
import io.qameta.allure.Allure;
import io.qameta.allure.AllureLifecycle;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;

import static com.frameworkium.core.ui.UITestLifecycle.get;

public class AllureScreenshotListener implements ConcurrentEventListener {
    private final AllureLifecycle allureLifecycle;

    public AllureScreenshotListener() {
        this.allureLifecycle = Allure.getLifecycle();
    }

    public void setEventPublisher(EventPublisher publisher) {
        publisher.registerHandlerFor(TestStepFinished.class, this::handleTestStepFinished);
    }

    private void handleTestStepFinished(final TestStepFinished event) {
        if (event.getResult().getStatus() == Status.FAILED) {
            try {
                byte[] screenshot = ((TakesScreenshot) get().getWebDriver()).getScreenshotAs(OutputType.BYTES);
                byte[] source = get().getWebDriver().getPageSource().getBytes();
                allureLifecycle.addAttachment("Screenshot_", "image/png", "png", screenshot);
                allureLifecycle.addAttachment("PageSource_", "text/html", "html", source);
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
