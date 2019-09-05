package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {
    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

    @FindBy(id = "EIM_SearchCase_1__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM_ListCaseSearchResults_1_interactiveListTable_processing")
    private WebElement processing;

    @FindBy(id = "EIM_ListCaseSearchResults_1_interactiveListTable")
    private WebElement allCasesTable;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCaseNameIncludes_3")
    private WebElement caseNameInputSearch;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    public void clickTheFirstCaseFromTheList() throws Exception {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(allCasesTable);
        List<WebElement> cases = allCasesTable.findElements(By.xpath(".//td[contains(@class,'CASE_NAME')]/a"));
        if (cases.isEmpty()) {
            throw new Exception("All Cases table contains no cases");
        }
        waits.waitForElementToBeClickableAndClick(cases.get(0));
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isAllCasesTableVisible() {
        waits.waitForElementInvisibility(processing);
        return driver.findElement(By.id("EIM_ListCaseSearchResults_1_interactiveListTable")).isDisplayed();
    }

    public void searchForACaseUsingCaseName(String name) throws Exception {
        waits.waitForElementVisibility(caseNameInputSearch);
        caseNameInputSearch.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementInvisibility(processing);
    }
}
