package com.netreveal.pages;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class HistoricalCaseDetailsPage extends CommonNetRevealPage<HistoricalCaseDetailsPage> {

    //@FindBy(xpath = "//a[contains(@id, 'VMRO_EIM_Customer_HistoricalCaseDetails') and contains(normalize-space(.), 'Historical Case Audit Log')]")
    //@FindBy(xpath = "//a[contains(@id, 'HistoricalCaseDetails') and contains(normalize-space(.), 'Historical Case Audit Log')]")
    @FindBy(xpath = "//a[contains(@id, 'HistoricalCase') and contains(normalize-space(.), 'Historical Case Audit Log')]")

    private WebElement caseAuditLog;

    public static HistoricalCaseDetailsPage initHistoricalCaseDetailsPage() {
        return new HistoricalCaseDetailsPage().get();
    }

    public void caseAuditLogClick() {
        waits.waitForElementToBeClickableAndClick(caseAuditLog);
    }

}