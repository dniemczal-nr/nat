package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.List;

public class SearchCasePage extends CommonNetRevealPage<SearchCasePage> {
    public static SearchCasePage initSearchCasePage() {
        return new SearchCasePage().get();
    }

    @FindBy(id = "EIM__SearchCase_Search__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "F_AML__SearchCase_Search")
    private WebElement searchCaseSection;

    @FindBy(id = "F_AML__SearchCase_Search__EIM_SearchCases_CaseIdentifier_2")
    private WebElement caseIdInput;

    @FindBy(id = "F_AML__SearchCase_Search__EIM_SearchCases_CaseName_2")
    private WebElement caseNameInput;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "F_AML__SearchCase_SearchResult_interactiveListTable")
    private WebElement caseListSearchResults;

    @FindBy(xpath = "(//tr/td[@class='SELECT_CASE sorting_1']/a)[1]")
    private WebElement firstElementFromCaseListTab;

    @FindBy(id = "F_AML__SearchCase_SearchResult_interactiveListTable_EIM_SearchCasesToLink_Status_2_filterCell")
    private WebElement statusSearchTdCell;

    @FindBy(id = "F_AML__SearchCase_SearchResult_interactiveListTable_processing")
    private WebElement processing;

    @FindBy(xpath = "//table[@id=\"F_AML__SearchCase_SearchResult_interactiveListTable\"]/tbody")
    private WebElement matchingCasesTableBody;

    @FindBy(xpath = "//table[@id=\"F_AML__SearchCase_SearchResult_interactiveListTable\"]/tbody"
            + "//td[contains(text(),'No records found')]")
    private WebElement noRecordsFound;


    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void searchCaseByCaseNameAndSelectTheCase(String caseName) {
        waits.waitForElementVisibility(caseNameInput);
        caseNameInput.clear();
        caseNameInput.sendKeys(caseName);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(firstElementFromCaseListTab);
    }

    public void listAllCases() {
        waits.waitForElementVisibility(caseIdInput);
        caseIdInput.sendKeys("*C*");
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public List<String> getStatusSearchOptions() {
        waits.waitForElementVisibility(statusSearchTdCell);
        waits.waitForElementInvisibility(processing);
        List<WebElement> webElements = new Select(statusSearchTdCell.findElement(By.xpath("./select"))).getOptions();
        List<String> options = new ArrayList<>();
        for (WebElement element : webElements) {
            options.add(element.getAttribute("textContent"));
        }
        return options;
    }

    public boolean isListEmptyForStatuses(List<String> statuses) {
        boolean isEmptyForStatuses = true;
        for (String status : statuses) {
            if (!isListEmptyForStatus(status)) {
                isEmptyForStatuses = false;
            }
        }
        return isEmptyForStatuses;
    }

    public boolean isListEmptyForStatus(String status) {
        waits.waitForElementVisibility(statusSearchTdCell);


        WebElement input = statusSearchTdCell.findElement(By.xpath(".//span/input"));
        input.clear();
        input.sendKeys(status);
        input.sendKeys(Keys.ENTER);

        //new Select(statusSearchTdCell.findElement(By.xpath("./select"))).selectByVisibleText(status);

        waits.waitForElementInvisibility(processing);
        waits.waitForElementVisibility(matchingCasesTableBody);
        waits.waitForElementVisibility(noRecordsFound);
        try {
            return noRecordsFound.isDisplayed();
        } catch (Exception e) {
            return false;
        }
    }
}
