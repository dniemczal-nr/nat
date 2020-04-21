package com.netreveal.pages.alert;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CreateAlertStepTwoPage extends CommonNetRevealPage<CreateAlertStepTwoPage> {
    public static CreateAlertStepTwoPage initCreateAlertStepTwoPage() {
        return new CreateAlertStepTwoPage().get();
    }

    @FindBy(xpath = "//input[@id='AML__CreateAlertStep2_v32_2__AML__AlertScore_Edit_v32_2']")
    private WebElement score;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement save;

    public void fillScore(String s) {
        waits.waitForElementVisibility(score);
        score.sendKeys(s);
    }

    public void clickNextPageButton() {
        waits.waitForElementToBeClickableAndClick(save);
    }
}

