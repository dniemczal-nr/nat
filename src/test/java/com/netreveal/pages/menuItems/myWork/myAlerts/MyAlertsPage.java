package com.netreveal.pages.menuItems.myWork.myAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.pages.MyAlerts;
import jdk.internal.org.jline.utils.Log;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;

public class MyAlertsPage extends CommonNetRevealPage<MyAlertsPage> {
    public static MyAlertsPage initMyAlertsPage() {
        return new MyAlertsPage().get();
    }

    @FindBy(xpath = "//span[contains(text(),'+/- Columns']")
    private WebElement plusMinusColumns;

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

    @FindBy(xpath = "//a[contains(@id,'MyAlertsLinkedTo')]")
    private WebElement linkedToSection;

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
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectColumnToBeVisible(String column) {
        waits.waitForElementToBeClickable(plusMinusColumns);
        clickColumnIfNotSelectedOnPlusMinusDropdown(column);
        clickColumnOnPlusMinusDropdown(column);
        String labelPath = "//div[text()=\"" + column + "\"]";
        WebElement columnLabel = driver.findElement(By.xpath(labelPath));
        waits.waitForElementVisibility(columnLabel);
        if (utils.isElementPresent(processingField)) {
            waits.waitForElementInvisibility(processingField, 10);
        }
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
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            waits.waitForElementToBeClickable(By.xpath(checkboxPath));
            if (!columnCheckbox.isSelected()) {
                columnCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find the checkbox for the column");
        }
    }

    public void clickColumnOnPlusMinusDropdown(String column) {
        String checkboxPath = "//span[text()=\"" + column + "\"]/preceding-sibling::input";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        waits.waitForElementToBeClickable(columnCheckbox);
        new Actions(driver).moveToElement(columnCheckbox).moveByOffset(-300, 0).pause(1000).click().pause(2000).build()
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

    private void waitForProcessingToFinish() {
        waits.waitForElementVisibility(processingField);
        waits.waitForElementInvisibility(processingField);
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport.getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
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
        //TO DO - recognizion if section is opened
        WebElement minMaxButton;
        try {
            minMaxButton = driver.findElement(By.xpath("//a[contains(@title,'Minimise')]"));
            minMaxButton.click();
        } catch (NoSuchElementException e) {
            minMaxButton = driver.findElement(By.xpath("//a[contains(@title,'Maximise')]"));
            Log.info("Page is already maximised.");
        }
    }

    public void maximiseLinkedToSection() {
        waits.waitForElementToBeClickableAndClick(linkedToSection);
    }

    public boolean isSearchForMyAlertsMaximized() {
        waits.waitForElementToBeClickable(linkedToSection);
        return (searchAlertId.isDisplayed() && clearButton.isDisplayed() && searchButton.isDisplayed()
                && createdBetweenFrom.isDisplayed());
    }

    /**
     * This function fill in the search criteria on My Alerts screen
     */
    public void fillAllAlertsFields(MyAlerts myAlerts, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        utils.selectElementByVisibleText(typeSubTypeDropDown, myAlerts.getTypeSubType());
                        break;
                    case "Alert ID":
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(myAlerts.getSearchAlertId());
                        break;
                    case "Date From":
                        waits.waitForElementVisibility(createdBetweenFrom);
                        createdBetweenFrom.clear();
                        createdBetweenFrom.sendKeys(myAlerts.getDateFrom());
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