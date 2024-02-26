package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class WlmTransactionFilteringAlertDetailsPage extends CommonNetRevealPage
        <WlmTransactionFilteringAlertDetailsPage> {

    public static WlmTransactionFilteringAlertDetailsPage initWlmTransactionFilteringAlertDetailsPage() {
        return new WlmTransactionFilteringAlertDetailsPage().get();
    }

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_WLM_AlertDetails_AssignedTo ')]")
    private WebElement assignedToUser;

    public String getAssignedToUser() {
        return assignedToUser.getText();
    }
}
