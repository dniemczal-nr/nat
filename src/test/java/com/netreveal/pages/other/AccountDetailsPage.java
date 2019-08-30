package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AccountDetailsPage extends CommonNetRevealPage<AccountDetailsPage> {
    public static AccountDetailsPage initAccountDetailsPage() {
        return new AccountDetailsPage().get();
    }

    @FindBy(id = "EIM_SubjectAccountSummaryEIM_SubjectAccountSummary_viewAll0_spanicon")
    private WebElement viewFullDetails;

    @FindBy (xpath = "//td[@width=\"50%\"]//label[contains(text(),\"Canal d'arrivée:\")]")
    private WebElement canalDarrivee;

    public void viewFullDetails() {
        waits.waitForElementToBeClickableAndClick(viewFullDetails);
        //waits.waitForElementVisibility(canalDarrivee);
    }
}
