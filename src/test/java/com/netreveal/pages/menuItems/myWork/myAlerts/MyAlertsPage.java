package com.netreveal.pages.menuItems.myWork.myAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.pages.MyAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

public class MyAlertsPage extends CommonNetRevealPage<MyAlertsPage> {

    public static MyAlertsPage initMyAlertsPage() {
        return new MyAlertsPage().get();
    }

    @FindBy(xpath = "//span[contains(text(),'+/- Columns']")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//a[contains(@title, 'Select to hide or show columns')]")
    private WebElement addColumnsMyAlerts;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'CUSTOMER_NAME')]/a)[1]")
    private WebElement firstMainCustomerName;

    @FindBy(xpath = "(//td[contains(@class,'RELATED_CASE')]//img)[1]")
    private WebElement firstRelatedCase;

    @FindBy(xpath = "//div[contains(@id,'Search')]//span[contains(@class,'minMax')]")
    private WebElement searchMyAlertsExpandArrow;

    @FindBy(xpath = "(//td[contains(@class,'CASE_NAME')])[1]")
    private WebElement firstCaseNameInAlertRow;

    @FindBy(xpath = "(//td[contains(@class,'RelatedCases_Link')]//img)[1]")
    private WebElement firstLinkCaseButtonInRelatedCasesPopup;

    @FindBy(xpath = "(//td[contains(@class,'RelatedCases_CaseName')])[1]")
    private WebElement firstCaseNameInRelatedCasesPopup;

    @FindBy(xpath = "//span[contains(@class,'hange') and contains(@class,'iew')]//parent::a")
    private WebElement changeOrResetViewDropdown;

    @FindBy(xpath = "(//a[contains(@class,'eset') and contains(@class,'utton')])[1]")
    private WebElement resetResultViewButton;

    @FindBy(xpath = "//select[contains(@id,'ORGUNIT_ID')]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement processingField;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_wrapper')]")
    private WebElement alertsSearchResultsTable;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//a[contains(@class,'minMaxButton')]")
    private WebElement minMaxButton;

    @FindBy(xpath = "//input[contains(@id,'MyAlertsIDentifier')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "//input[contains(@name,'CREATION_TIMESTAMP_FROM')]")
    private WebElement createdBetweenFrom;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//select[contains(@id,'SOURCE_SYSTEM')]")
    private WebElement systemSourceDropDown;

    @FindBy(xpath = "//a[contains(@id,'MyAlertsLinkedTo')]")
    private WebElement linkedToSection;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameFieldInLinkedToSection;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_CustomerRiskRate')]")
    private WebElement customerRiskRateFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_BranchName')]")
    private WebElement branchFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_MyAlertList_EmployeeName')]")
    private WebElement relationshipManagerFilterCell;

    @FindBy(xpath = "//td[contains(@id,'interactiveListTable_EIM_CaseStatus')]/span/input")
    private WebElement caseStatusFilterCell;

    @FindBy(xpath = "//td[contains(@id,'interactiveListTable_EIM_CaseStatus')]/span/button")
    private WebElement caseStatusFilterArrowToDropdown;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_CaseReason')]")
    private WebElement caseReasonFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_PepFlag')]")
    private WebElement pepFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_RcaFlag')]")
    private WebElement rcaFilterCell;

    public void clickSearch() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectColumnToBeVisible(String column) {
        waits.waitForElementToBeClickableAndClick(addColumnsMyAlerts);
        clickColumnOnPlusMinusDropdown(column);
        String labelPath = "//div[text()=\"" + column + "\"]";
        WebElement columnLabel = driver.findElement(By.xpath(labelPath));
        waits.waitForElementVisibility(columnLabel);
        if (utils.isElementPresent(processingField)) {
            waits.waitForElementInvisibility(processingField, 10);
        }
    }

    public void selectColumnToBeVisibleMyAlerts(String column) {
        waits.waitForElementToBeClickableAndClick(addColumnsMyAlerts);
        clickColumnIfNotSelectedOnPlusMinusDropdownMyAlerts(column);
        String labelPath = "//div[text()=\"" + column + "\"]";
        WebElement columnLabel = driver.findElement(By.xpath(labelPath));
        waits.waitForElementVisibility(columnLabel);
        if (utils.isElementPresent(processingField)) {
            waits.waitForElementInvisibility(processingField, 5);
        }
    }

    public void resetResultView() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(changeOrResetViewDropdown);
        waits.waitForElementToBeClickableAndClick(resetResultViewButton);
        waits.waitForProcessingToFinish(processingTable);
    }

    public void selectColumnToBeInvisible(String column) {
        String checkboxPath = "//span[text()=\"" + column + "\"]/preceding-sibling::input";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            waits.waitForElementToBeClickable(columnCheckbox);
            if (columnCheckbox.isSelected()) {
                columnCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find the checkbox for the column");
        }
        clickColumnOnPlusMinusDropdown(column);
    }

    public void clickColumnIfNotSelectedOnPlusMinusDropdown(String column) {
        String checkboxPath = "//span[text()=\"" + column + "\"]/preceding-sibling::input";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        waits.waitForElementToBeClickableAndClick(addColumnsMyAlerts);
        try {
            waits.waitForElementToBeClickable(By.xpath(checkboxPath));
            if (!columnCheckbox.isSelected()) {
                columnCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find the checkbox for the column");
        }
    }

    public void clickColumnIfNotSelectedOnPlusMinusDropdownMyAlerts(String column) {
        String checkboxPath = "//span[text()=\"" + column + "\"]";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        try {
            waits.waitForElementToBeClickable(By.xpath(checkboxPath));
            if (!columnCheckbox.isSelected()) {
                columnCheckbox.click();
            }
            new Actions(driver).moveToElement(columnCheckbox)
                    .moveByOffset(-300, 0)
                    .pause(1000)
                    .click()
                    .pause(2000)
                    .build()
                    .perform();
            waits.waitForElementInvisibility(columnCheckbox);
        } catch (Exception e) {
            System.out.println("Could not find the checkbox for the column");
        }
    }

    public void clickColumnOnPlusMinusDropdown(String column) {
        String checkboxPath = "//span[text()=\"" + column + "\"]";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        waits.waitForElementToBeClickableAndClick(columnCheckbox);
        new Actions(driver).moveToElement(columnCheckbox)
                .moveByOffset(-300, 0)
                .pause(1000)
                .click()
                .pause(2000)
                .build()
                .perform();
        waits.waitForElementInvisibility(columnCheckbox);
    }

    public boolean isColumnVisible(String column) {
        String columnPath = "//div[text()=\"" + column + "\"]";
        return utils.isElementPresent(By.xpath(columnPath));
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            if (!organizationUnitDropDown.isDisplayed()) {
                minMaxButton.click();
            }
            waits.waitForElementToBeClickable(organizationUnitDropDown);
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void fillDateFromField(String date) {
        if (utils.isElementPresent(createdBetweenFrom)) {
            waits.waitForElementToBeClickableAndClick(minMaxButton);
        }
        waits.waitForElementToBeClickable(createdBetweenFrom);
        createdBetweenFrom.clear();
        createdBetweenFrom.sendKeys(date);
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.sendKeys(id);
    }

    public void selectFirstAvailableCustomerLinkOfAlert() {
        waits.waitForElementToBeClickableAndClick(firstMainCustomerName);
    }

    public void expandSearchMyAlertsSection() {
        if (!searchAlertId.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(searchMyAlertsExpandArrow);
        }
    }

    public void searchRememberedAlert() {
        resetResultView();
        expandSearchMyAlertsSection();
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void linkAlertToFirstCaseInRelatedCasesPopup() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(firstLinkCaseButtonInRelatedCasesPopup);
    }

    public void clickOnRelatedCasesForFirstAlert() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(firstRelatedCase);
    }

    public String getFirstCaseNameFromRelatedCasesPopup() {
        waits.waitForProcessingToFinish(processingTable);
        return firstCaseNameInRelatedCasesPopup.getText();
    }

    public boolean isCaseNameVisibleInFirstAlertRow(String caseName) {
        String firstCaseName = firstCaseNameInAlertRow.getText();
        return firstCaseName.contains(caseName);
    }

    private void waitForProcessingToFinish() {
        waits.waitForElementVisibility(processingField);
        waits.waitForElementInvisibility(processingField);
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(processingField);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

    public void selectStatus(String status) {
        String path = "//select[@id=\"EIM_MyAlertsSearch_6__STATUS_ID\"]/option[contains(text(),\"" + status + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void selectType(String type) {
        String path = "//select[@id=\"EIM_MyAlertsSearch_6__DOMAIN_ID\"]/option[contains(text(),\"" + type + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
    }

    public void maximiseSearchWindow() {
        waits.waitForElementToBeClickableAndClick(minMaxButton);
    }

    public void maximiseLinkedToSection() {
        if (!caseNameFieldInLinkedToSection.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(linkedToSection);
        }
    }

    public boolean isSearchForMyAlertsMaximized() {
        waits.waitForElementToBeClickable(linkedToSection);
        return (searchAlertId.isDisplayed()
                && clearButton.isDisplayed()
                && searchButton.isDisplayed()
                && createdBetweenFrom.isDisplayed());
    }

    /**
     * This function fill in the search criteria on My Alerts screen
     */
    public void fillAllAlertsFields(List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, value);
                        break;
                    case "Source":
                        waits.waitForElementVisibility(systemSourceDropDown);
                        utils.chooseValueFromSelectDropdown(systemSourceDropDown, value);
                        break;
                    case "Alert ID":
                        value = value.equals("remembered") ? scenarioDataContainer.getValue("alertId") : value;
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(value);
                        break;
                    case "Date From":
                        waits.waitForElementVisibility(createdBetweenFrom);
                        createdBetweenFrom.clear();
                        createdBetweenFrom.sendKeys(value);
                        break;
                    default:
                        break;
                }
            }
        }
    }

    /**
     * Function which allows to use dynamic filter on the result section of search screen
     */
    public void dynamicallyFilterBasedOnTheColumn(MyAlerts myAlerts, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Customer Risk Rate":
                        waits.waitForElementVisibility(customerRiskRateFilterCell);
                        customerRiskRateFilterCell.clear();
                        customerRiskRateFilterCell.sendKeys(myAlerts.getCustomerRiskRate());
                        break;
                    case "Branch":
                        waits.waitForElementVisibility(branchFilterCell);
                        branchFilterCell.clear();
                        branchFilterCell.sendKeys(myAlerts.getBranch());
                        break;
                    case "Relationship Manager":
                        waits.waitForElementVisibility(relationshipManagerFilterCell);
                        relationshipManagerFilterCell.clear();
                        relationshipManagerFilterCell.sendKeys(myAlerts.getRelationshipManager());
                        break;
                    case "Case Status":
                        waits.waitForElementVisibility(caseStatusFilterCell);
                        caseStatusFilterCell.clear();
                        caseStatusFilterCell.sendKeys(myAlerts.getCaseStatus());
                        waits.waitForElementToBeClickableAndClick(caseStatusFilterArrowToDropdown);
                        break;
                    case "Case Reason":
                        waits.waitForElementVisibility(caseReasonFilterCell);
                        caseReasonFilterCell.clear();
                        caseReasonFilterCell.sendKeys(myAlerts.getCaseReason());
                        break;
                    case "PEP":
                        waits.waitForElementVisibility(pepFilterCell);
                        pepFilterCell.clear();
                        pepFilterCell.sendKeys(myAlerts.getPep());
                        break;
                    case "RCA":
                        waits.waitForElementVisibility(rcaFilterCell);
                        rcaFilterCell.clear();
                        rcaFilterCell.sendKeys(myAlerts.getRca());
                        break;
                    default:
                        break;
                }
            }
        }
    }
}