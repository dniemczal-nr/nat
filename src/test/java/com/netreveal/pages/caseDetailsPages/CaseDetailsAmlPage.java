package com.netreveal.pages.caseDetailsPages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CaseDetailsAmlPage extends CaseDetailsPage<CaseDetailsAmlPage> {
    @FindBy(xpath = "//div[contains(@id,\"outerSection\")][contains(@id,\"CaseKeyAction\")]")
    private WebElement keyActionsSection;

    public static CaseDetailsAmlPage initCaseDetailsAmlPage() {
        return new CaseDetailsAmlPage().get();
    }

    @Override
    public String getStatus() {
        waits.waitForElementVisibility(keyActionsSection);
        String[] splitSectionName = keyActionsSection.getText().split(": ");
        return splitSectionName[0];
    }
}