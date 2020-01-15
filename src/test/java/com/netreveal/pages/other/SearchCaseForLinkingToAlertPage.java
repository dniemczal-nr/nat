package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;

public class SearchCaseForLinkingToAlertPage extends CommonNetRevealPage<SearchCaseForLinkingToAlertPage> {
    public static SearchCaseForLinkingToAlertPage initSearchCaseForLinkingToAlertPage() {
        return new SearchCaseForLinkingToAlertPage().get();
    }

    @FindBy(id = "F_AML__SearchCase_Search__EIM_SearchCases_CaseName_2")
    private WebElement caseNameSearchInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "F_AML__SearchCase_SearchResult_interactiveListTable")
    private WebElement searchResultTable;

    public void searchForAndSelectACaseByName(String name) throws Exception {
        waits.waitForElementVisibility(caseNameSearchInput);
        caseNameSearchInput.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementInvisibility(By.id("F_AML__SearchCase_SearchResult_interactiveListTable_processing"));
        waits.waitForElementVisibility(searchResultTable);
        this.wait(1);
        List<WebElement> cases = searchResultTable.findElements(
                By.xpath(".//tr[@role='row']/td[contains(@class,'SELECT_CASE')]/a"));
        if (cases.isEmpty()) {
            throw new Exception("Result Table contains no cases!");
        }
        waits.waitForElementToBeClickableAndClick(cases.get(0));
    }

    private void wait(int seconds) {
        try {
            waits.waitForElementVisibility(By.id("fakeWaitingElement"), seconds);
        } catch (Exception ignore) {
            //
        }
    }
}
