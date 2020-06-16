package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.SearchCase;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

public class SearchCasePage extends CommonNetRevealPage<SearchCasePage> {
    public static SearchCasePage initSearchCasePage() {
        return new SearchCasePage().get();
    }

    @FindBy(id = "EIM__SearchCase_Search__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_CustomerName")
    private WebElement customerName;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_CaseIdentifier")
    private WebElement caseIdentifer;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_CaseName")
    private WebElement caseName;

    @FindBy(id = "EIM__SearchCase_Search__STATUS_ID")
    private WebElement caseStatusDropDown;

    @FindBy(id = "EIM__SearchCase_Search__DOMAIN_ID")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "EIM__SearchCase_Search__PRIORITY")
    private WebElement priorityDropDown;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_AgeInDays__FROM")
    private WebElement ageFrom;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_AgeInDays__TO")
    private WebElement ageTo;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_AlternateIdentifier")
    private WebElement alternateIdentifier;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_Description")
    private WebElement description;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_AssignedTo")
    private WebElement assignedTo;

    @FindBy(id = "EIM__SearchCase_Search__RISK")
    private WebElement riskDropDown;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_AccountName")
    private WebElement accountName;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_CustomerID")
    private WebElement customerId;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_AccountID")
    private WebElement accountId;

    @FindBy(xpath = "//a[contains(@id, 'SearchCases_LinkedTo')]")
    private WebElement linkedToLabel;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(xpath = "//div[contains(@id, 'interactiveListTable_processing')]")
    private WebElement processingField;

    @FindBy(xpath = "//a[contains(@id, 'interactiveListTable_next')]")
    private WebElement nextResultPage;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void fillSearchCaseFields(SearchCase searchCase, List<Map<String, String>> mapList) {
        expandAllCollapsedElementsOnPage();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        utils.selectElementByVisibleText(typeSubTypeDropDown, searchCase.getTypeSubType());
                        break;
                    case "Case Identifier":
                        waits.waitForElementVisibility(caseIdentifer);
                        caseIdentifer.clear();
                        caseIdentifer.sendKeys(searchCase.getCaseIdentifier());
                        break;
                    case "Case Name":
                        waits.waitForElementVisibility(caseName);
                        caseName.clear();
                        caseName.sendKeys(searchCase.getCaseName());
                        break;
                    case "Case Status":
                        waits.waitForElementVisibility(caseStatusDropDown);
                        utils.selectElementByVisibleText(caseStatusDropDown, searchCase.getCaseStatus());
                        break;
                    case "Priority":
                        waits.waitForElementVisibility(priorityDropDown);
                        utils.selectElementByVisibleText(priorityDropDown, searchCase.getPriority());
                        break;
                    case "Age From":
                        waits.waitForElementVisibility(ageFrom);
                        ageFrom.clear();
                        ageFrom.sendKeys(searchCase.getAgeFrom());
                        break;
                    case "Age To":
                        waits.waitForElementVisibility(ageTo);
                        ageTo.clear();
                        ageTo.sendKeys(searchCase.getAgeTo());
                        break;
                    case "Alternate Identifier":
                        waits.waitForElementVisibility(alternateIdentifier);
                        alternateIdentifier.clear();
                        alternateIdentifier.sendKeys(searchCase.getAlternateIdentifier());
                        break;
                    case "Description":
                        waits.waitForElementVisibility(description);
                        description.clear();
                        description.sendKeys(searchCase.getDescription());
                        break;
                    case "Assigned To":
                        waits.waitForElementVisibility(assignedTo);
                        assignedTo.clear();
                        assignedTo.sendKeys(searchCase.getAssignedTo());
                        break;
                    case "Organization Unit":
                        waits.waitForElementVisibility(organizationUnitDropDown);
                        utils.selectElementByVisibleText(organizationUnitDropDown, searchCase.getOrgUnit());
                        break;
                    case "Risk":
                        waits.waitForElementVisibility(riskDropDown);
                        utils.selectElementByVisibleText(riskDropDown, searchCase.getRisk());
                        break;
                    case "Customer Name":
                        waits.waitForElementVisibility(customerName);
                        customerName.clear();
                        customerName.sendKeys(searchCase.getCustomerName());
                        break;
                    case "Account Name":
                        waits.waitForElementVisibility(accountName);
                        accountName.clear();
                        accountName.sendKeys(searchCase.getAccountName());
                        break;
                    case "Customer ID":
                        waits.waitForElementVisibility(customerId);
                        customerId.clear();
                        customerId.sendKeys(searchCase.getCustomerId());
                        break;
                    case "Account ID":
                        waits.waitForElementVisibility(accountId);
                        accountId.clear();
                        accountId.sendKeys(searchCase.getAccountId());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    private void processingWait() {
        try {
            waits.waitForElementVisibility(processingField);
        } catch (Exception ignore) {
            //ignore
        } finally {
            waits.waitForElementInvisibility(processingField);
        }
    }

    public void selectFirstCase() {
        String path = "(//td[contains(concat(' ',normalize-space(@class),' '),"
                + "'SELECT_CASE')]/a)[1]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void selectFirstNotLockedCase() {
        By firstNotLockedCase = By.xpath("(//table//tbody//tr[not(.//img)]"
                + "//td[contains(concat(' ',normalize-space(@class),' '),'SELECT_CASE')]/a)[1]");
        By firstCase = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                + "'SELECT_CASE')]/a)[1]");

        waits.waitForElementToBeClickable(firstCase);
        while (!utils.isElementPresent(firstNotLockedCase)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
        waits.waitForElementToBeClickableAndClick(firstNotLockedCase);
    }
}