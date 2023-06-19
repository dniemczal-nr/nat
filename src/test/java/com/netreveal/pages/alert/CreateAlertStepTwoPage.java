package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertStepTwoPage extends CommonNetRevealPage<CreateAlertStepTwoPage> {
    public static CreateAlertStepTwoPage initCreateAlertStepTwoPage() {
        return new CreateAlertStepTwoPage().get();
    }

    @FindBy(xpath = "//input[contains(@name,'ALERT_SCORE')]")
    private WebElement score;

    @FindBy(xpath = "//input[contains(@name,'DUE_DATE')]")
    private WebElement dueDate;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement save;

    public void fillScore(String s) {
        waits.waitForElementVisibility(score);
        score.sendKeys(s);
    }

    public void clickNextPageButton() {
        waits.waitForElementToBeClickableAndClick(save);
    }

    public void fillDueDate() {
        dueDate.click();
        dueDate.sendKeys(utils.getSampleDueDate());
        dueDate.sendKeys(Keys.ENTER);
    }
}