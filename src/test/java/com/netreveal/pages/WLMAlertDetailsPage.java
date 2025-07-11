package com.netreveal.pages;

import org.openqa.selenium.*;
import org.openqa.selenium.support.FindBy;

public class WLMAlertDetailsPage extends CommonNetRevealPage<WLMAlertDetailsPage> {

    @FindBy(xpath = "//a[@id='SNB_WLM_BatchAlertDetails_Sectiontab' and contains(text(),'Alert Management')]")
    private WebElement alertManagement;

    public static WLMAlertDetailsPage initWLMAlertDetailsPage() {
        return new WLMAlertDetailsPage().get();
    }

    public void alertManagementClick() {
        waits.waitForElementToBeClickableAndClick(alertManagement);
    }

}
