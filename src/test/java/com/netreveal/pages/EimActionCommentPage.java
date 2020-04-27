package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimActionCommentPage extends CommonNetRevealPage<EimActionCommentPage> {
    public static EimActionCommentPage initEimActionCommentPage() {
        return new EimActionCommentPage().get();
    }

    @FindBy(xpath = "//input[contains(@id, 'EIM__GetNextAlert_LinkAlertToCase__2')]")
    private WebElement stayOnThisAlert;

    public void selectStayOnThisAlert() {
        waits.waitForElementVisibility(stayOnThisAlert);
        if (!stayOnThisAlert.isSelected()) {
            stayOnThisAlert.click();
        }
    }
}