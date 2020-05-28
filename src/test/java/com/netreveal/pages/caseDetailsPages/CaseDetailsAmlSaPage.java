package com.netreveal.pages.caseDetailsPages;

public class CaseDetailsAmlSaPage extends CaseDetailsPage<CaseDetailsAmlSaPage> {
    public static CaseDetailsAmlSaPage initCaseDetailsAmlSaPage() {
        return new CaseDetailsAmlSaPage().get();
    }

    @Override
    public String getStatus() {
        waits.waitForElementVisibility(keyActionsLink);
        return keyActionsLink.getText();
    }
}