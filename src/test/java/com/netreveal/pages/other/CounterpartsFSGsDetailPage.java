package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CounterpartsFSGsDetailPage extends CommonNetRevealPage<CounterpartsFSGsDetailPage> {
    public static CounterpartsFSGsDetailPage initCounterpartsFSGsDetailPage() {
        return new CounterpartsFSGsDetailPage().get();
    }

    @FindBy (xpath = "//span[input[@name=\"STATUS\"]]")
    private WebElement status;

    @FindBy (xpath = "//label[contains(text(),\"Activités constatées\")]")
    private WebElement activitesConstatees;

    @FindBy (xpath = "//span[contains(text(),\"Activités constatées\")]")
    private WebElement activitesConstateesListTable;

    @FindBy (id = "EIM_CustBioSummaryPersonalEIM_Sctn_BioSummary_viewFullPerDetails0_spanicon")
    private WebElement viewDetails;

    @FindBy (id = "EIM_CustTransSearchPersonal__ACCOUNT")
    private WebElement accountId;

    @FindBy (id = "clear_spanicon")
    private WebElement clearButton;

    @FindBy (id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy (id = "EIM_CustTransSearchPersonal__EIM_CustomerTransSearchPersonal_searchFrom__FROM")
    private WebElement dateFrom;

    @FindBy (xpath = "//td[@width=\"50%\"]//label[contains(text(),\"Canal d'arrivée:\")]")
    private WebElement canalDarrivee;

    public String getCustomerStatus() {
        return status.getText();
    }

    public void viewFullDetails() {
        waits.waitForElementToBeClickable(viewDetails);
        viewDetails.click();
        waits.waitForElementVisibility(canalDarrivee);
    }

    public boolean isActivitesConstateesDisplayed() {
        return activitesConstatees.isDisplayed();
    }

    public boolean isActivitesConstateesDisplayedOnListTable() {
        try {
            waits.waitForElementVisibility(activitesConstateesListTable);
            return activitesConstateesListTable.isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }

    public void selectTab(String tab) {
        WebElement element = driver.findElement(
                By.xpath("//ul[@class=\"tabs multipleTabs\"]//a[contains(text(),\"" + tab + "\")]"));
        waits.waitForElementToBeClickable(element);
        element.click();
    }

    public boolean isSearchForTransactionsMaximized() {
        return (accountId.isDisplayed()
                && clearButton.isDisplayed()
                && rechercherButton.isDisplayed()
                && dateFrom.isDisplayed());
    }
}
