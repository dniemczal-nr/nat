package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.concurrent.TimeUnit;

import static com.util.Config.getCurrentIterationNumber;
import static org.awaitility.Awaitility.await;

public class ZeppelinPage extends BasePage<ZeppelinPage> {

    @FindBy(xpath = "//button[@uib-tooltip='Run all paragraphs']")
    private WebElement runAllButton;

    @FindBy(xpath = "//button[text()='OK']")
    private WebElement okButton;

    private Utils utils = new Utils();
    protected Waits waits = new Waits();

    public static ZeppelinPage initZeppelinPage() {
        return new ZeppelinPage().get();
    }

    public void openNote(String name) throws InterruptedException {
        waits.waitForElementToBeClickableAndClick(By.xpath("//div[@class='ng-scope']//a[text()='" + name + "']"));
        Thread.sleep(5000);
    }

    public Boolean isRowCorrect(String col1, String col2, String col3) {
        String xpath = "//div[1]/div[contains(text(),'" + col1 + "')]"
                + "/../../div[2]/div[contains(text(),'" + col2 + "')]"
                + "/../../div[3]/div[contains(text(),'" + col3 + "')]";
        waits.waitForElementVisibility(driver.findElement(By.xpath(xpath)));
        return utils.isElementPresent(driver.findElement(By.xpath(xpath)));
    }

    public void updateIteration(String profileKey, String profileKeyShort) throws InterruptedException {
        String xpath = "//*[contains(text(),"
                + "'" + profileKey + "')]";
        waits.waitForElementVisibility(driver.findElement(By.xpath(xpath)));
        WebElement element = driver.findElement(By.xpath(xpath));
        ((JavascriptExecutor)driver).executeScript("arguments[0].innerText = 'test123'", element);
        Actions action = new Actions(driver);
        action.moveToElement(driver.findElement(By.xpath("//*[contains(text(),'test123')]")))
                .doubleClick()
                .sendKeys(getCurrentIterationNumber()
                        + "_" + profileKeyShort)
                .build()
                .perform();
        Thread.sleep(1000);
    }

    public void runAll() throws InterruptedException {
        ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView();", runAllButton);
        Thread.sleep(1000);
        waits.waitForElementToBeClickableAndClick(runAllButton);
        waits.waitForElementToBeClickableAndClick(okButton);
        String xpath = "//span[text()=' FINISHED ']";
        await()
                .atMost(3, TimeUnit.MINUTES)
                .pollDelay(30, TimeUnit.SECONDS)
                .pollInterval(10, TimeUnit.SECONDS)
                .until(() -> driver.findElements(By.xpath(xpath)).size() >= 3);
    }
}
