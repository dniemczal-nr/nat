package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Waits;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class SearchForCaseWorkflow extends CommonNetRevealPage<SearchForCaseWorkflow> {

    @FindBy(xpath = "//td[contains(@class, 'SELECT')]/a[contains(@title, 'Select')]")
    private WebElement firstCaseLink;

    public static SearchForCaseWorkflow initCaseDetailsPage() {
        return new SearchForCaseWorkflow().get();
    }

    public void selectFirstCase() {
        new Waits().waitForElementToBeClickableAndClick(firstCaseLink);
    }
}

