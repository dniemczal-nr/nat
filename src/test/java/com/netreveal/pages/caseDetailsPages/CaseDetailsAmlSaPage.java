package com.netreveal.pages.caseDetailsPages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CaseDetailsAmlSaPage extends CaseDetailsPage<CaseDetailsAmlSaPage> {

    @FindBy(xpath = "//div[contains(@id, 'outerSection')][contains(@id, 'CaseKeyAction')]")
    private WebElement keyActionsSection;

    public static CaseDetailsAmlSaPage initCaseDetailsAmlSaPage() {
        return new CaseDetailsAmlSaPage().get();
    }

    @Override
    public String getStatus() {
        waits.waitForElementVisibility(keyActionsSection);
        return keyActionsSection.getText().split(": ")[0];
    }
}