package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.WlmCases;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

import static com.netreveal.support.ScenarioDataContainer.Property.caseId;

public class WlmCasesPage extends CommonNetRevealPage<WlmCasesPage> {
    public static WlmCasesPage initWlmCasesPage() {
        return new WlmCasesPage().get();
    }

    @FindBy(xpath = "//input[contains(@id, 'SearchCreatedDate__FROM')]")
    private WebElement createdBetweenFrom;

    @FindBy(xpath = "//input[contains(@id, 'SearchCaseIdentifier')]")
    private WebElement caseIdentifier;

    @FindBy(xpath = "//input[contains(@id, 'SearchCaseNameIncludes')]")
    private WebElement caseName;

    @FindBy(xpath = "//input[contains(@id, 'SearchCreatedDate__TO')]")
    private WebElement createdBetweenTo;

    @FindBy(xpath = "//input[contains(@id, 'SearchAlternateCaseId')]")
    private WebElement alternateIdentifier;

    @FindBy(xpath = "//input[contains(@id, 'SearchAssignedTo')]")
    private WebElement assignedTo;

    @FindBy(xpath = "//input[contains(@id, 'SearchClosedOnTimestamp_3__FROM')]")
    private WebElement closedBetweenFrom;

    @FindBy(xpath = "//input[contains(@id, 'SearchClosedOnTimestamp_3__TO')]")
    private WebElement closedBetweenTo;

    @FindBy(xpath = "//input[contains(@id, 'SearchCustomerName')]")
    private WebElement customerName;

    @FindBy(xpath = "//input[contains(@id, 'SearchAccName')]")
    private WebElement accountName;

    @FindBy(xpath = "//input[contains(@id, 'EmployeeName')]")
    private WebElement employeeName;

    @FindBy(xpath = "//input[contains(@id, 'SearchCustomerId')]")
    private WebElement customerId;

    @FindBy(xpath = "//input[contains(@id, 'SearchAccountId')]")
    private WebElement accountId;

    @FindBy(xpath = "//input[contains(@id, 'EmployeeID')]")
    private WebElement employeeId;

    @FindBy(xpath = "//select[contains(@id, 'WLM_CASE_TYPE')]")
    private WebElement caseTypeDropdown;

    @FindBy(xpath = "//select[contains(@id, 'STATUS_ID')]")
    private WebElement statusDropdown;

    @FindBy(xpath = "//select[contains(@id, 'RISK')]")
    private WebElement riskDropdown;

    @FindBy(xpath = "//select[contains(@id, 'WLM_CASE_SOURCE_TYPE')]")
    private WebElement sourceTypeDropdown;

    @FindBy(xpath = "//select[contains(@id, 'ORGUNIT_ID')]")
    private WebElement organizationUnitDropdown;

    @FindBy(xpath = "//select[contains(@id, 'PRIORITY')]")
    private WebElement priorityDropdown;

    @FindBy(id = "//input[contains(@id, 'Description')]")
    private WebElement description;

    @FindBy(id = "//span[contains(text(), 'Search')]")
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

    @FindBy(xpath = "//a[contains(@id, 'LinkedTo')]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//a[contains(@id, 'SearchOtherAttributes')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//a[contains(@id, 'AssignmentAttributes')]")
    private WebElement assignmentAttributesLabel;

    @FindBy(xpath = "//div[contains(@id, 'interactiveListTable_processing')]")
    private WebElement processingWait;

    @FindBy(xpath = "//div[contains(text(), 'Case Age')]")
    private WebElement caseAgeLabel;

    private void expandLabels() {
        if (!customerName.isDisplayed()) {
            linkedToLabel.click();
        }
        if (!caseTypeDropdown.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    public void fillWlmCasesFields(WlmCases wlmCases, List<Map<String, String>> mapList) throws Exception {
        expandLabels();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Case Identifier":
                        waits.waitForElementVisibility(caseIdentifier);
                        caseIdentifier.clear();
                        if (wlmCases.getCaseIdentifier().toLowerCase().equals("saved")) {
                            caseIdentifier.sendKeys(scenarioDataContainer.getValue(caseId));
                        } else {
                            caseIdentifier.sendKeys(wlmCases.getCaseIdentifier());
                        }
                        break;
                    case "Case Name":
                        waits.waitForElementVisibility(caseName);
                        caseName.clear();
                        caseName.sendKeys(wlmCases.getCaseName());
                        break;
                    case "Created Between From":
                        waits.waitForElementVisibility(createdBetweenFrom);
                        createdBetweenFrom.clear();
                        createdBetweenFrom.sendKeys(wlmCases.getCreatedBetweenFrom());
                        break;
                    case "Created Between To":
                        waits.waitForElementVisibility(createdBetweenTo);
                        createdBetweenTo.clear();
                        createdBetweenTo.sendKeys(wlmCases.getCreatedBetweenTo());
                        break;
                    case "Alternate Identifier":
                        waits.waitForElementVisibility(alternateIdentifier);
                        alternateIdentifier.clear();
                        alternateIdentifier.sendKeys(wlmCases.getAlternateIdentifier());
                        break;
                    case "Assigned To":
                        waits.waitForElementVisibility(assignedTo);
                        assignedTo.clear();
                        assignedTo.sendKeys(wlmCases.getAssignedTo());
                        break;
                    case "Closed Between From":
                        waits.waitForElementVisibility(closedBetweenFrom);
                        closedBetweenFrom.clear();
                        closedBetweenFrom.sendKeys(wlmCases.getClosedBetweenFrom());
                        break;
                    case "Closed Between To":
                        waits.waitForElementVisibility(closedBetweenTo);
                        closedBetweenTo.clear();
                        closedBetweenTo.sendKeys(wlmCases.getClosedBetweenTo());
                        break;
                    case "Customer Name":
                        waits.waitForElementVisibility(customerName);
                        customerName.clear();
                        customerName.sendKeys(wlmCases.getCustomerName());
                        break;
                    case "Account Name":
                        waits.waitForElementVisibility(accountName);
                        accountName.clear();
                        accountName.sendKeys(wlmCases.getAccountName());
                        break;
                    case "Employee Name":
                        waits.waitForElementVisibility(employeeName);
                        employeeName.clear();
                        employeeName.sendKeys(wlmCases.getEmployeeName());
                        break;
                    case "Customer ID":
                        waits.waitForElementVisibility(customerId);
                        customerId.clear();
                        customerId.sendKeys(wlmCases.getCustomerId());
                        break;
                    case "Account ID":
                        waits.waitForElementVisibility(accountId);
                        accountId.clear();
                        accountId.sendKeys(wlmCases.getAccountId());
                        break;
                    case "Employee ID":
                        waits.waitForElementVisibility(employeeId);
                        employeeId.clear();
                        employeeId.sendKeys(wlmCases.getEmployeeId());
                        break;
                    case "Case Type":
                        waits.waitForElementVisibility(caseTypeDropdown);
                        utils.selectElementByVisibleText(caseTypeDropdown, wlmCases.getCaseType());
                        break;
                    case "Status":
                        waits.waitForElementVisibility(statusDropdown);
                        utils.selectElementByVisibleText(statusDropdown, wlmCases.getStatus());
                        break;
                    case "Risk":
                        waits.waitForElementVisibility(riskDropdown);
                        utils.selectElementByVisibleText(riskDropdown, wlmCases.getRisk());
                        break;
                    case "Organization Unit":
                        waits.waitForElementVisibility(organizationUnitDropdown);
                        utils.selectElementByVisibleText(organizationUnitDropdown, wlmCases.getOrgUnit());
                        break;
                    case "Priority":
                        waits.waitForElementVisibility(priorityDropdown);
                        utils.selectElementByVisibleText(priorityDropdown, wlmCases.getPriority());
                        break;
                    case "Description":
                        waits.waitForElementVisibility(description);
                        description.clear();
                        description.sendKeys(wlmCases.getDescription());
                        break;
                    case "Source Type":
                        waits.waitForElementVisibility(sourceTypeDropdown);
                        utils.selectElementByVisibleText(sourceTypeDropdown, wlmCases.getSourceType());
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

    private void processingWait() {
        String processingXpath = "//div[contains(@id, 'interactiveListTable_processing')]";
        wait.until(ExpectedConditions.invisibilityOfElementLocated(By.xpath(processingXpath)));
    }

    /**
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

    public void sortMatchingCasesTableByCaseAge() {
        caseAgeLabel.click();
        processingWait();
    }
}
