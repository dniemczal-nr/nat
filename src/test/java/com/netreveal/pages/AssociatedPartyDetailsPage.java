package com.netreveal.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AssociatedPartyDetailsPage extends CommonNetRevealPage<AssociatedPartyDetailsPage> {

    @FindBy(xpath = "//span[contains(@class,'field')][contains(@class,'Switch')]/a")
    private WebElement cddViewButton;

    public static AssociatedPartyDetailsPage initAssociatedPartyDetailsPage() {
        return new AssociatedPartyDetailsPage().get();
    }

    public void openTab(String tabName) {
        waits.waitForElementToBeClickableAndClick(By.xpath("//a[contains(@id,'tab')][text()='" + tabName + "']"));
    }

    public void switchCddView(String viewName) {
        if (cddViewButton.findElement(By.xpath("./b")).getText().equals(viewName)) {
            cddViewButton.click();
        }
    }
}