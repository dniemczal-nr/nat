package com.netreveal.glue;

import cucumber.api.Scenario;
import cucumber.api.java.After;
import cucumber.api.java.Before;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;

import java.util.HashMap;

import static com.frameworkium.core.ui.tests.BaseUITest.getWebDriver;

public class Hooks {
    private World world;

    public Hooks(World world) {
        this.world = world;
    }

    @Before
    public void before(Scenario scenario) {
        world.container = new HashMap<>();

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
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}