package com.netreveal.pages.other.task;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class CaseSelectRelationPage extends CommonNetRevealPage<CaseSelectRelationPage> {
    public static CaseSelectRelationPage initCaseSelectRelationPage() {
        return new CaseSelectRelationPage().get();
    }

    @FindBy(xpath = "//a[contains(@id,\'EIM_CaseAssociatedParty_"
            + "ChangePartyAssociationTypeEIM_UpdateAssociation_21\')]")
    private WebElement saveButton;

    @FindBy(xpath = "//select[contains(@name,\'NEW_LINK_CODE\')]")
    private WebElement dropdown;

    public void changeRelationAndPerform(String option) {
        selectElementByVisibleText(dropdown,option);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }
}
