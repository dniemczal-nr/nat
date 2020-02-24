package com.netreveal.glue;

//import com.netreveal.pages.MainMenuPage;
import cucumber.api.Scenario;
import cucumber.api.java.After;
import cucumber.api.java.Before;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;

import static com.frameworkium.core.ui.tests.BaseUITest.getWebDriver;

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
                byte[] screenshot = ((TakesScreenshot) getWebDriver())
                        .getScreenshotAs(OutputType.BYTES);
                scenario.embed(screenshot, "image/png");
                byte[] source = getWebDriver().getPageSource().getBytes();
                scenario.embed(source, "text/html");
                //MainMenuPage mainMenuPage = MainMenuPage.initMainMenuPage();
                //mainMenuPage.goToMainMenuSection();
                //mainMenuPage.clickOnLogout();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }

    }
}