package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AccountDetailsPage extends CommonNetRevealPage<AccountDetailsPage> {
    public static AccountDetailsPage initAccountDetailsPage() {
        return new AccountDetailsPage().get();
    }

    @FindBy(id = "EIM_SubjectAccountSummaryEIM_SubjectAccountSummary_viewAll0_spanicon")
    private WebElement viewFullDetails;

    @FindBy(xpath = "//td[@width=\"50%\"]//label[contains(text(),\"Canal d'arrivée:\")]")
    private WebElement canalDarrivee;

    @FindBy(id = "EIM_SubjectAccountDetailsHeadSummarytab")
    private WebElement headSummaryTab;

    @FindBy(id = "EIM_SubjectAccountCustomerListtab")
    private WebElement customerListTab;

    @FindBy(id = "EIM_SubjectAccountCardstab")
    private WebElement cardsTab;

    @FindBy(id = "EIM_Section_AccountRecentEventstab")
    private WebElement accountRecentEventsTab;

    public void viewFullDetails() {
        waits.waitForElementToBeClickableAndClick(viewFullDetails);
    }

    public void selectTab(String tab) {
        WebElement element = driver.findElement(
                By.xpath("//ul[@class=\"tabs multipleTabs\"]//a[contains(text(),\"" + tab + "\")]"));
        waits.waitForElementToBeClickableAndClick(element);
    }

    public boolean isTabPresent(String tab) {
        switch (tab) {
            case "Résumé":
                return utils.isElementPresent(headSummaryTab);
            case "Clients":
                return utils.isElementPresent(customerListTab);
            case "Cartes":
                return utils.isElementPresent(cardsTab);
            case "Evènements récents":
                return utils.isElementPresent(accountRecentEventsTab);
            default:
                return false;
        }
    }
}
