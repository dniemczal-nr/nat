package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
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

    public String getCustomerStatus() {
        return status.getText();
    }

    public void viewFullDetails() {
        viewDetails.click();
    }

    public boolean isActivitesConstateesDisplayed() {
        return activitesConstatees.isDisplayed();
    }

    public boolean isActivitesConstateesDisplayedOnListTable() {
        return activitesConstateesListTable.isDisplayed();
    }
}
