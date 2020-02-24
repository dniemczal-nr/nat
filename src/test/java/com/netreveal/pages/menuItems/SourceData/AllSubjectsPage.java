package com.netreveal.pages.menuItems.SourceData;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AllSubjectsPage extends CommonNetRevealPage<AllSubjectsPage> {

    public static AllSubjectsPage initAllSubjectsPage() {
        return new AllSubjectsPage().get();
    }

    @FindBy(xpath = "//td[contains(@class,\'ASSOCIATED_PARTY_NAME\')]/*")
    private WebElement fistSubjectOnList;
    
    public void selectFirstSubject() {
        waits.waitForElementToBeClickableAndClick(fistSubjectOnList);
    }
}