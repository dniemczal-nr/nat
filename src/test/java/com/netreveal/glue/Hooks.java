package com.netreveal.glue;

import com.netreveal.pages.LoginPage;
import com.netreveal.pages.MainMenuPage;
import com.netreveal.support.DatabaseConnection;
import cucumber.api.Scenario;
import cucumber.api.java.After;
import cucumber.api.java.Before;
import org.openqa.selenium.OutputType;
import org.openqa.selenium.TakesScreenshot;

import static com.frameworkium.core.ui.UITestLifecycle.get;
import static com.google.common.truth.Truth.assertThat;

public class Hooks {
    private static boolean beforeAll = false;
    private LoginPage loginPage;
    private MainMenuPage mainMenuPage;

    @Before
    public void afterAllThread() {
        if (!beforeAll) {
            Runtime.getRuntime().addShutdownHook(new Thread(() -> {
                // Close connection pool
                if (!DatabaseConnection.getDataSource().isClosed()) {
                    DatabaseConnection.getDataSource().close();
                }
            }));
            beforeAll = true;
            System.out.println("Before all");
        }
    }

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

        if (scenario.isFailed()) {
            try {
                mainMenuPage = MainMenuPage.initMainMenuPage();
                mainMenuPage.goToMainMenuSection();
                loginPage = LoginPage.initLoginPage();
                loginPage = mainMenuPage.clickOnLogout();
                assertThat(loginPage.isUserLoggedOut()).isTrue();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }

}