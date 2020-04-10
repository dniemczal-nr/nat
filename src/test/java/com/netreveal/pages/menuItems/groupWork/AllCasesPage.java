package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllCases;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

import static com.netreveal.support.ScenarioDataContainer.Property.caseId;

public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {
    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

    @FindBy(id = "EIM_SearchCase_1__ORGUNIT_ID")
    private WebElement organizationUnitDropdown;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCreatedDate__FROM")
    private WebElement createdBetweenFrom;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCaseIdentifier_4")
    private WebElement caseIdentifier;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCaseNameIncludes_3")
    private WebElement caseName;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCreatedDate__TO")
    private WebElement createdBetweenTo;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchAlternateCaseId_3")
    private WebElement alternateIdentifier;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchAssignedTo_3")
    private WebElement assignedTo;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchClosedOnTimestamp_3__FROM")
    private WebElement closedBetweenFrom;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchClosedOnTimestamp_3__TO")
    private WebElement closedBetweenTo;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCustomerName_6")
    private WebElement customerName;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchAccName_3")
    private WebElement accountName;

    @FindBy(id = "EIM_SearchCase_1__EIM_AllCases_EmployeeName")
    private WebElement employeeName;

    @FindBy(id = "EIM_SearchCase_1__EIM_CaseSearchCustomerId")
    private WebElement customerId;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchAccountId_4")
    private WebElement accountId;

    @FindBy(id = "EIM_SearchCase_1__EIM_AllCases_EmployeeID")
    private WebElement employeeId;

    @FindBy(id = "EIM_SearchCase_1__DOMAIN_ID")
    private WebElement typeSubTypeDropdown;

    @FindBy(id = "EIM_SearchCase_1__STATUS_ID")
    private WebElement statusDropdown;

    @FindBy(id = "EIM_SearchCase_1__RISK")
    private WebElement riskDropdown;

    @FindBy(id = "EIM_SearchCase_1__PRIORITY")
    private WebElement priorityDropdown;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCaseDescriptionIncludes_3")
    private WebElement description;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//div[@class=\"warning\"]")
    private WebElement warning;

    private static final String sBack = "back";
    @FindBy(id = sBack)
    private WebElement backButton;

    @FindBy(id = "EIM_ListCaseSearchResults_1_interactiveListTable_next")
    private WebElement nextResultPage;

    @FindBy(id = "EIM_buttonSection_14EIM_Toolbar_Item_1684_button20")
    private WebElement createNewCaseButton;

    @FindBy(xpath = "//a[contains(@id, 'EIM_LinkedTo_3')]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//a[contains(@id, 'EIM_SearchOtherAttributes')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//a[contains(@id, 'EIM_AllCases_AssignmentAttributes')]")
    private WebElement assignmentAttributesLabel;

    private void expandLabels() {
        waits.waitForElementToBeClickableAndClick(caseIdentifier);
        if (!customerName.isDisplayed()) {
            linkedToLabel.click();
        }
        if (!typeSubTypeDropdown.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    public void fillAllCasesFields(AllCases allCases, List<Map<String, String>> mapList) throws Exception {
        expandLabels();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Case Identifier":
                        waits.waitForElementVisibility(caseIdentifier);
                        caseIdentifier.clear();
                        if (allCases.getCaseIdentifier().toLowerCase().equals("saved")) {
                            caseIdentifier.sendKeys(scenarioDataContainer.getValue(caseId));
                        } else {
                            caseIdentifier.sendKeys(allCases.getCaseIdentifier());
                        }
                        break;
                    case "Case Name":
                        waits.waitForElementVisibility(caseName);
                        caseName.clear();
                        caseName.sendKeys(allCases.getCaseName());
                        break;
                    case "Created Between From":
                        waits.waitForElementVisibility(createdBetweenFrom);
                        createdBetweenFrom.clear();
                        createdBetweenFrom.sendKeys(allCases.getCreatedBetweenFrom());
                        break;
                    case "Created Between To":
                        waits.waitForElementVisibility(createdBetweenTo);
                        createdBetweenTo.clear();
                        createdBetweenTo.sendKeys(allCases.getCreatedBetweenTo());
                        break;
                    case "Alternate Identifier":
                        waits.waitForElementVisibility(alternateIdentifier);
                        alternateIdentifier.clear();
                        alternateIdentifier.sendKeys(allCases.getAlternateIdentifier());
                        break;
                    case "Assigned To":
                        waits.waitForElementVisibility(assignedTo);
                        assignedTo.clear();
                        assignedTo.sendKeys(allCases.getAssignedTo());
                        break;
                    case "Closed Between From":
                        waits.waitForElementVisibility(closedBetweenFrom);
                        closedBetweenFrom.clear();
                        closedBetweenFrom.sendKeys(allCases.getClosedBetweenFrom());
                        break;
                    case "Closed Between To":
                        waits.waitForElementVisibility(closedBetweenTo);
                        closedBetweenTo.clear();
                        closedBetweenTo.sendKeys(allCases.getClosedBetweenTo());
                        break;
                    case "Customer Name":
                        waits.waitForElementVisibility(customerName);
                        customerName.clear();
                        customerName.sendKeys(allCases.getCustomerName());
                        break;
                    case "Account Name":
                        waits.waitForElementVisibility(accountName);
                        accountName.clear();
                        accountName.sendKeys(allCases.getAccountName());
                        break;
                    case "Employee Name":
                        waits.waitForElementVisibility(employeeName);
                        employeeName.clear();
                        employeeName.sendKeys(allCases.getEmployeeName());
                        break;
                    case "Customer ID":
                        waits.waitForElementVisibility(customerId);
                        customerId.clear();
                        customerId.sendKeys(allCases.getCustomerId());
                        break;
                    case "Account ID":
                        waits.waitForElementVisibility(accountId);
                        accountId.clear();
                        accountId.sendKeys(allCases.getAccountId());
                        break;
                    case "Employee ID":
                        waits.waitForElementVisibility(employeeId);
                        employeeId.clear();
                        employeeId.sendKeys(allCases.getEmployeeId());
                        break;
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropdown);
                        utils.selectElementByVisibleText(typeSubTypeDropdown, allCases.getTypeSubType());
                        break;
                    case "Status":
                        waits.waitForElementVisibility(statusDropdown);
                        utils.selectElementByVisibleText(statusDropdown, allCases.getStatus());
                        break;
                    case "Risk":
                        waits.waitForElementVisibility(riskDropdown);
                        utils.selectElementByVisibleText(riskDropdown, allCases.getRisk());
                        break;
                    case "Organization Unit":
                        waits.waitForElementVisibility(organizationUnitDropdown);
                        utils.selectElementByVisibleText(organizationUnitDropdown, allCases.getOrgUnit());
                        break;
                    case "Priority":
                        waits.waitForElementVisibility(priorityDropdown);
                        utils.selectElementByVisibleText(priorityDropdown, allCases.getPriority());
                        break;
                    case "Description":
                        waits.waitForElementVisibility(description);
                        description.clear();
                        description.sendKeys(allCases.getDescription());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropdown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void fillDateFromField(String date) {
        if (utils.isElementPresent(createdBetweenFrom)) {
            createdBetweenFrom.clear();
            createdBetweenFrom.sendKeys(date);
        }
    }

    public void searchForSavedCaseId() throws Exception {
        waits.waitForElementVisibility(caseIdentifier);
        caseIdentifier.clear();
        caseIdentifier.sendKeys(scenarioDataContainer.getValue(caseId));
        clickSearch();
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        }
    }

    /**
     *
     */
    public void openFirstAvailableCase() {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                String path = "(//td[contains(concat(' ',normalize-space(@class),' '),"
                        + "'CASE_NAME')]/a)[" + row + "]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                    new Actions(driver).pause(2000)
                            .moveToElement(driver.findElement(By.id(sBack)))
                            .click()
                            .build()
                            .perform();
                    row++;
                } else {
                    found = true;
                }
            }
            if (!found) {
                nextResultPage.click();
                row = 1;
            }
        }
    }

    public void clickCreateNewButton() {
        waits.waitForElementToBeClickableAndClick(createNewCaseButton);
    }

    public void selectFirstCase() {
        String path = "(//td[contains(concat(' ',normalize-space(@class),' '),"
                + "'CASE_NAME')]/a)[1]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void selectFirstNotLockedCase() {
        By firstNotLockedCase = By.xpath("(//table[contains(@id, 'ListCaseSearchResults')]//tbody//tr[not(.//img)]"
                + "//td[contains(concat(' ',normalize-space(@class),' '),'CASE_NAME')]/a)[1]");
        By firstCase = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                + "'CASE_NAME')]/a)[1]");

        waits.waitForElementToBeClickable(firstCase);
        while (!utils.isElementPresent(firstNotLockedCase)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
        waits.waitForElementToBeClickableAndClick(firstNotLockedCase);
    }
}
