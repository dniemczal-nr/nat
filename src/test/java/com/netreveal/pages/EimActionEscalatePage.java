package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class EimActionEscalatePage extends CommonNetRevealPage<EimActionEscalatePage> {
    public static EimActionEscalatePage initEimActionEscalatePage() {
        return new EimActionEscalatePage().get();
    }

    @FindBy(id = "WLM_SelectReasonAndComment_GetNext__EIM__GetNextAlert__0")
    private WebElement getNextAlertButton;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    public void selectGetNextAlert() {
        waits.waitForElementVisibility(getNextAlertButton);
        if (!getNextAlertButton.isSelected()) {
            getNextAlertButton.click();
        }
        saveButton.click();
    }

}
