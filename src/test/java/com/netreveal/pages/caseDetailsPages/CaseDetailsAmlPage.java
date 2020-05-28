package com.netreveal.pages.caseDetailsPages;

public class CaseDetailsAmlPage extends CaseDetailsPage<CaseDetailsAmlPage> {
    public static CaseDetailsAmlPage initCaseDetailsAmlPage() {
        return new CaseDetailsAmlPage().get();
    }

    @Override
    public String getStatus() {
        waits.waitForElementVisibility(keyActionsLink);
        return keyActionsLink.getText();
    }
}