package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.NoSuchElementException;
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

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCaseIdentifier_4")
    private WebElement caseIdInputSearch;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchAssignedTo_3")
    private WebElement caseAssigneeInputSearch;

    @FindBy(xpath = "//td[@id=\"EIM_ListCaseSearchResults_1_interactiveListTable_EIM_"
            + "CaseStatusResourceKey_filterCell\"]//input")
    private WebElement caseStatusFilerInput;

    @FindBy(id = "EIM_ListCaseSearchResults_1_interactiveListTable_EIM_AssignedTo_8_filterCell_0")
    private WebElement caseAssigneeFilterInput;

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
        return allCasesTable.isDisplayed();
    }

    public void searchForACaseUsingCaseName(String name) throws Exception {
        waits.waitForElementVisibility(caseNameInputSearch);
        caseNameInputSearch.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementInvisibility(processing);
    }

    public void listAllCases() {
        waits.waitForElementVisibility(caseIdInputSearch);
        caseIdInputSearch.sendKeys("*C*");
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementInvisibility(processing);
    }

    public void filterListWithStatus(String caseStatus) {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(caseStatusFilerInput);
        caseStatusFilerInput.clear();
        caseStatusFilerInput.sendKeys(caseStatus);
        caseStatusFilerInput.sendKeys(Keys.ENTER);
        waits.waitForElementInvisibility(processing);
    }

    public void filterListWithAssignee(String assignedTo) {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(caseAssigneeInputSearch);
        caseAssigneeInputSearch.clear();
        caseAssigneeInputSearch.sendKeys(assignedTo);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementInvisibility(processing);
    }

    public void selectFirstNotLockedCase() throws Exception {
        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(allCasesTable);
        List<WebElement> rows = allCasesTable.findElements(
                By.xpath(".//tbody/tr[@role='row']"));
        if (rows.isEmpty()) {
            throw new Exception("All cases table is empty!");
        }
        for (WebElement row : rows) {
            try {
                row.findElement(By.xpath(".//img[@alt='Row locked']"));
            } catch (NoSuchElementException e) {
                row.findElement(By.xpath(".//td[contains(@class,'CASE_NAME')]/a")).click();
                break;
            }
        }
    }
}
