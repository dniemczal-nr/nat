package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class SearchCasePage extends CommonNetRevealPage<SearchCasePage> {
    public static SearchCasePage initSearchCasePage() {
        return new SearchCasePage().get();
    }

    @FindBy(id = "EIM__SearchCase_Search__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "F_AML__SearchCase_Search")
    private WebElement searchCaseSection;

    @FindBy(id = "F_AML__SearchCase_Search__EIM_SearchCases_CaseName_2")
    private WebElement caseNameInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "F_AML__SearchCase_SearchResult_interactiveListTable")
    private WebElement caseListSearchResults;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void searchCaseByCaseName(String caseName) {
        waits.waitForElementVisibility(searchCaseSection);
        waits.waitForElementVisibility(caseNameInput);
        caseNameInput.clear();
        caseNameInput.sendKeys(caseName);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstCaseFromTheList() {
        waits.waitForElementVisibility(caseListSearchResults);
        List<WebElement> cases = caseListSearchResults.findElements(By.xpath("tr/td/a"));
        cases.get(0).click();
    }
}
