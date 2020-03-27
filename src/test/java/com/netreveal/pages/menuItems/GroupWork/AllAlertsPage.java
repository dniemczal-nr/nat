package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllAlerts;
import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    @FindBy(id = "main-content")
    private WebElement header;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "back")
    private WebElement backButton;

    @FindBy(id = "EIM_AlertsSearchResults_2_interactiveListTable")
    private WebElement alertsSearchResultsTable;

    @FindBy(id = "EIM_AlertsSearchResults_2_interactiveListTable_processing")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(id = "EIM_AlertsSearch_ISP__DOMAIN_ID")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "EIM_AlertsSearch_ISP__SOURCE_SYSTEM")
    private WebElement alertSourceDropDown;

    @FindBy(id = "EIM_AlertsSearch__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM_AlertsSearch__EIM_SMAlertScenario")
    private WebElement scenarioTextbox;

    @FindBy(id = "EIM__AllAlerts_SupplementaryAttributes_1")
    private WebElement supplementaryAttributesLabel;

    @FindBy(id = "EIM_AlertsSearch_ISP__EIM_SearchAlertCreatedBetween_1__FROM")
    private WebElement dateFrom;

    @FindBy(xpath = "//input[@id='EIM_AlertsSearch_ISP__EIM_AssignedToSep_1']")
    private WebElement assignedToField;

    @FindBy(id = "EIM_AlertsSearch_ISP__EIM_SearchAlertId_1")
    private WebElement searchAlertId;

    @FindBy(xpath = "//th[contains(concat(\" \",normalize-space(@class),\" \"),\"AGE_IN_DAYS\")]"
            + "/div[@class=\"DataTables_sort_wrapper\"]")
    private WebElement ageInDaysColumn;

    @FindBy(xpath = "//span[text()=\"+/- Columns\"]")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//span[text()=\"Description\"]/preceding-sibling::input")
    private WebElement descriptionCheckbox;

    @FindBy(xpath = "//div[@class=\"DTTT_collection_background\"]")
    private WebElement background;

    @FindBy(xpath = "//div[text()=\"Description\"]")
    private WebElement descriptionLabel;

    @FindBy(id = "EIM_AlertsSearch_ISP__ACTIVE_FLAG")
    private WebElement activeFlag;

    @FindBy(id = "EIM_AlertsSearchResults_2_interactiveListTable_processing")
    private WebElement processingField;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(xpath = "//div[@class=\"warning\"]")
    private WebElement warning;

    @FindBy(xpath = ("//div[text()=\"Description\"]"))
    private WebElement description;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_next")
    private WebElement nextResultPage;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_EIM_ScenarioNameExtended_filterCell_0")
    private WebElement scenarioNameFilterField;

    @FindBy(id = "popup_EIM_AlertsSearchResultsrow0__EIM_ScenarioNameExtended__EIM_Description_PopupScenarioName")
    private WebElement scenarioNameShowMore;

    @FindBy(xpath = "//div[@id=\"EIM_Description_PopupScenarioName\"]"
            + "//span[@class=\"pairRight fieldspan_EIM_ScenarioName_PopupScenarioName noLabel \"]")
    private WebElement scenarioNamePopupMessage;

    @FindBy(xpath = "(//td[contains(concat(\" \",normalize-space(@class),\" \"),\"CREATION_TIMESTAMP\")])[1]")
    private WebElement firstCreationDate;

    @FindBy(id = "hrefEIM_AlertsSearchResults_2__EIM_AlertAssignedTo_v32_2__EIM_AlertsSearchResults_2row3")
    private WebElement assignToMe;

    @FindBy(id = "EIM_AlertsSearch_ISP__STATUS_ID")
    private WebElement alertStatus;

    @FindBy(id = "EIM_AlertsSearch_ISP__ACTIVE_FLAG")
    private WebElement activeInactiveStatus;

    @FindBy(xpath = "//td[@class=' ALERT_IDENTIFIER']//descendant::a[1]")
    private WebElement alertIdentifier;

    @FindBy(xpath = "//*[contains(text(),'Assign to me')]")
    private WebElement assignToMee;

    @FindBy(id = "EIM_AlertsSearchResults_2_interactiveListTable_EIM_CustomerRiskRate_2_filterCell_0")
    private WebElement customerRiskRateFilterCell;

    @FindBy(id = "EIM_AlertsSearchResults_2_interactiveListTable_EIM_BranchName_2_filterCell_0")
    private WebElement branchFilterCell;

    @FindBy(id = "EIM_AlertsSearchResults_2_interactiveListTable_EIM_AllAlerts_EmployeeName_2_filterCell_0")
    private WebElement relationshipManagerFilterCell;

    @FindBy(xpath = "//td[@id=\"EIM_MyAlertsSearchResults_1_interactiveListTable_EIM_CaseStatus_1_filterCell\"]"
            + "/span[@class=\"ui-combobox\"]"
            + "/input[@class=\"ui-widget ui-widget-content ui-corner-left ui-combobox-input ui-autocomplete-input\"]")
    private WebElement caseStatusFilterCell;

    @FindBy(xpath = "//td[@id=\"EIM_MyAlertsSearchResults_1_interactiveListTable_EIM_CaseStatus_1_filterCell\"]"
            + "/span[@class=\"ui-combobox\"]/button[@class=\"ui-button ui-widget ui-button-icon-only ui-corner-right "
            + "ui-button-icon ui-combobox-button\"]/span[@class=\"ui-button-icon ui-icon ui-icon-triangle-1-s\"]")
    private WebElement caseStatusFilterArrowToDropdown;

    @FindBy(id = "EIM_AlertsSearchResults_2_interactiveListTable_EIM_CaseReason_1_filterCell_0")
    private WebElement caseReasonFilterCell;

    @FindBy(id = "EIM_AlertsSearchResults_2_interactiveListTable_EIM_PepFlag_2_filterCell_0")
    private WebElement pepFilterCell;

    @FindBy(id = "EIM_AlertsSearchResults_2_interactiveListTable_EIM_RcaFlag_2_filterCell_0")
    private WebElement rcaFilterCell;

    @FindBy(xpath = "//input[@name='checkedRow3927']")
    private WebElement checkboxButtonOnMatchingAlertsSection;

    @FindBy(xpath = "(//td[@class=' check']/input[@type='checkbox'])[1]")
    private WebElement checkboxButtonOnMatchingAlertsSection2;

    @FindBy(xpath = "//input[@name='checkedRow3741']")
    private WebElement checkboxButtonOnMatchingAlertsSection3;

    @FindBy(id = "EIM_AlertsSearchResults_2EIM_LinkAlertToCurrentCase_1_26_spanicon")
    private WebElement linkAlertToCurrentCaseButton;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement commentField;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]"
            + "/a[contains(text(),\"A\")])[1]")
    private WebElement firstAvailableAlert;

    @FindBy(id = "EIM_AlertsSearchResults_2EIM_Nutto_MyAlertCreateNewCaseLinkAlert_3_25_spanicon")
    private WebElement linkAlertToNewCaseButton;

    @FindBy(id = "EIM_AlertsSearchResults_2EIM_MyAlert_LinkToExistingCase_2_27_spanicon")
    private WebElement linkAlertToExistingCaseButton;

    @FindBy(id = "EIM_AlertsSearchResults_2EIM_LinkAlertToCurrentCase_1_26_spanicon")
    private WebElement linkAlertToCurentCaseButton;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_CaseIdentifier")
    private WebElement searchCaseId;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'SELECT_CASE')]/a)[1]")
    private WebElement firstAvailableCase;

    @FindBy(xpath = "//a[contains(text(),'Manual Alert Details')]")
    private WebElement alertDetailsHeader;

    @FindBy(id = "EIM_AlertsSearchResults_2_interactiveListTable_paginate")
    private WebElement previousNextButton;

    @FindBy(id = "clear_spanicon")
    private WebElement clearButton;

    @FindBy(xpath = "(//input[@type='checkbox'])[2]")
    private WebElement firstIndividualCheckboxButton;

    @FindBy(xpath = "//span[contains(@id,'AssignAlert')]")
    private WebElement assignIcon;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlert;

    @FindBy(xpath = "//td[@class=\" ASSIGNED_TO\"]")
    private WebElement assignment;

    @FindBy(xpath = "//input[@id='EIM_AlertsSearch_ISP__EIM_AssignedToSep_1']")
    private WebElement assignToTextArea;

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        }
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(processingField);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    /**
     * @param mapList
     */
    public void fillAllAlertsFields(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        selectElementByVisibleText(typeSubTypeDropDown, allAlerts.getTypeSubType());
                        break;
                    case "Alert Source":
                        waits.waitForElementVisibility(alertSourceDropDown);
                        selectElementByVisibleText(alertSourceDropDown, allAlerts.getAlertSource());
                        break;
                    case "Alert ID":
                        waits.waitForElementVisibility(searchAlertId);
                        searchAlertId.clear();
                        searchAlertId.sendKeys(allAlerts.getSearchAlertId());
                        break;
                    case "Date From":
                        waits.waitForElementVisibility(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(allAlerts.getDateFrom());
                        break;
                    case "Assigned to":
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(allAlerts.getAssignedTo());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void fillDateFromField(String date) {
        dateFrom.clear();
        dateFrom.sendKeys(date);
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.clear();
        searchAlertId.sendKeys(id);
    }

    public Boolean checkOpenForColumn(String name) {
        return ageInDaysColumn.getText().equals(name);
    }

    public void selectDescriptionToBeVisible() {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            waits.waitForElementToBeClickable(descriptionCheckbox);
            if (!descriptionCheckbox.isSelected()) {
                descriptionCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find Description Checkbox");
        }
        waits.waitForElementToBeClickable(descriptionCheckbox);
        new Actions(driver).moveToElement(descriptionCheckbox)
                .moveByOffset(-300, 0)
                .pause(1000)
                .click()
                .pause(2000)
                .build()
                .perform();
        waits.waitForElementInvisibility(descriptionCheckbox);
        waits.waitForElementVisibility(descriptionLabel);
    }

    public void selectDescriptionToBeInvisible() {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            waits.waitForElementToBeClickable(descriptionCheckbox);
            if (descriptionCheckbox.isSelected()) {
                descriptionCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find Description Checkbox");
        }
        waits.waitForElementToBeClickable(descriptionCheckbox);
        new Actions(driver).moveToElement(descriptionCheckbox)
                .moveByOffset(-300, 0)
                .pause(1000)
                .click()
                .pause(2000)
                .build()
                .perform();
        waits.waitForElementInvisibility(descriptionCheckbox);
    }

    public boolean isDescriptionVisible() {
        return utils.isElementPresent(description);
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
        new Actions(driver).moveToElement(columnCheckbox)
                .moveByOffset(-300, 0)
                .pause(1000)
                .click()
                .pause(2000)
                .build()
                .perform();
        waits.waitForElementInvisibility(columnCheckbox);
    }

    public void selectColumnToBeVisible(String column) {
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

    public boolean isColumnVisible(String column) {
        String columnPath = "//div[text()=\"" + column + "\"]";
        return utils.isElementPresent(By.xpath(columnPath));
    }

    public void selectStatus(String status) {
        String path = "//select[@id=\"EIM_AlertsSearch_ISP__STATUS_ID\"]/option[contains(text(),\'" + status + "\')]";
        waits.waitForElementToBeClickable(activeFlag);
        utils.selectElementByVisibleText(activeFlag, "Active");
        if (!utils.isElementPresent(By.xpath(path))) {
            utils.selectElementByVisibleText(activeFlag, "Inactive");
        }
        waits.waitForElementToBeClickable(By.xpath(path));
        utils.selectElementByVisibleText(alertStatus, status);
    }

    public void openAdditionalAttributesSection() {
        if (!activeFlag.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    /**
     * @param status
     */
    public void openAlertInStatus(String status) {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                String path = "(//tr/td[contains(text(),'" + status + "')]/preceding-sibling::"
                        + "td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[" + row + "]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                    new Actions(driver).pause(2000)
                            .moveToElement(backButton)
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

    public void openAlertFromListWithRow(String row) {
        String path = "(//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a[" + row + "])";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement firstAlert = driver.findElement(By.xpath(path));
        firstAlert.click();
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isElementPresentOnPlusMinusList(String value) {
        String element = "//a[@aria-controls=\"EIM_AlertsSearchResults_interactiveListTable\"]"
                + "/span[contains(text(),\"" + value + "\")]";
        if (utils.isElementPresent(By.xpath(element))) {
            waits.waitForElementVisibility(By.xpath(element));
            return driver.findElement(By.xpath(element)).isDisplayed();
        } else {
            return false;
        }
    }

    private void waitForProcessingToFinish() {
        try {
            waits.waitForElementVisibility(processingField);
            waits.waitForElementInvisibility(processingField);
        } catch (Exception ignored) {
        }
    }

    public int getNumberOfCharsScenarioNamePopup() {
        waits.waitForElementVisibility(scenarioNameShowMore);
        Actions action = new Actions(driver);
        action.moveToElement(scenarioNameShowMore).perform();
        waits.waitForElementVisibility(scenarioNamePopupMessage);
        action.moveToElement(scenarioNameFilterField).perform();
        return scenarioNamePopupMessage.getText().length();
    }

    public void filterResultsTableByScenarioName(String value) {
        waits.waitForElementVisibility(scenarioNameFilterField);
        scenarioNameFilterField.clear();
        scenarioNameFilterField.sendKeys(value);
        waitForProcessingToFinish();
    }

    public String getFirstCreationDate() {
        boolean found = false;
        WebElement element = null;
        if (utils.isElementPresent(processingField)) {
            waitForProcessingToFinish();
        }
        while (!found) {
            waits.waitForElementVisibility(firstCreationDate);
            for (int x = 1; x < 20; x++) {
                element = driver.findElement(By.xpath("(//td[contains(concat(\" \",normalize-space(@class),"
                        + "\" \"),\"CREATION_TIMESTAMP\")])[" + x + "]"));
                if (!element.getText().equals("")) {
                    found = true;
                    break;
                }
            }
            nextResultPage.click();
        }
        return element.getText();
    }

    private void expandSupplementaryAttributesLabel() {
        if (!activeFlag.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    public void assignToMe() {
        waits.waitForElementToBeClickableAndClick(assignToMe);
    }

    public boolean isAssignToMePresent() {
        try {
            if (assignToMe.isDisplayed()) {
                return true;
            } else {
                return false;
            }
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isEditAlertOptionPresent() {
        try {
            if (alertIdentifier.isEnabled()) {
                return true;
            } else {
                return false;
            }
        } catch (Exception e) {
            return false;
        }
    }

    /**
     * Function which allows to use dynamic filter on the result section of search screen
     */
    public void dynamicallyFilterBasedOnTheColumn(AllAlerts allAlerts, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Customer Risk Rate":
                        waits.waitForElementVisibility(customerRiskRateFilterCell);
                        customerRiskRateFilterCell.clear();
                        customerRiskRateFilterCell.sendKeys(allAlerts.getCustomerRiskRate());
                        break;
                    case "Branch":
                        waits.waitForElementVisibility(branchFilterCell);
                        branchFilterCell.clear();
                        branchFilterCell.sendKeys(allAlerts.getBranch());
                        break;
                    case "Relationship Manager":
                        waits.waitForElementVisibility(relationshipManagerFilterCell);
                        relationshipManagerFilterCell.clear();
                        relationshipManagerFilterCell.sendKeys(allAlerts.getRelationshipManager());
                        break;
                    case "Case Status":
                        waits.waitForElementVisibility(caseStatusFilterCell);
                        caseStatusFilterCell.clear();
                        caseStatusFilterCell.sendKeys(allAlerts.getCaseStatus());
                        waits.waitForElementToBeClickableAndClick(caseStatusFilterArrowToDropdown);
                        break;
                    case "Case Reason":
                        waits.waitForElementVisibility(caseReasonFilterCell);
                        caseReasonFilterCell.clear();
                        caseReasonFilterCell.sendKeys(allAlerts.getCaseReason());
                        break;
                    case "PEP":
                        waits.waitForElementVisibility(pepFilterCell);
                        pepFilterCell.clear();
                        pepFilterCell.sendKeys(allAlerts.getPep());
                        break;
                    case "RCA":
                        waits.waitForElementVisibility(rcaFilterCell);
                        rcaFilterCell.clear();
                        rcaFilterCell.sendKeys(allAlerts.getRca());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void chooseFirstAlertCheckBox() {
        waits.waitForElementToBeClickableAndClick(checkboxButtonOnMatchingAlertsSection2);
    }

    public void chooseFirstAlertCheckBoxOnMatchingAlertsSection() {
        waits.waitForElementToBeClickableAndClick(checkboxButtonOnMatchingAlertsSection3);
    }

    public void linkAlertToCurrentCase() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCurrentCaseButton);
    }

    public void provideLinkActionComment() {
        commentField.sendKeys("BEAST comment");
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementToBeClickableAndClick(firstAvailableAlert);
    }

    public void selectType(String type) {
        String path = "//select[@id=\"EIM_AlertsSearch_ISP__DOMAIN_ID\"]"
                + "/option[contains(text(),\"" + type + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void linkAlertToNewCase() {
        waits.waitForElementToBeClickableAndClick(linkAlertToNewCaseButton);
    }

    public void fillSearchCaseIdField(String id) {
        searchCaseId.clear();
        searchCaseId.sendKeys(id);
    }

    public void selectFirstAvailableCase() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCase);
    }

    public void chooseLinkAlertToExistingCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAlertToExistingCaseButton);
    }

    public boolean isCorrectIconPresent(String iconType) {
        switch (iconType.toLowerCase()) {
            case "link to new case":
                if (utils.isElementPresent(linkAlertToNewCaseButton)) {
                    return true;
                }
                break;
            case "link to existing case":
                if (utils.isElementPresent(linkAlertToExistingCaseButton)) {
                    return true;
                }
                break;
            case "link to current case":
                if (utils.isElementPresent(linkAlertToCurrentCaseButton)) {
                    return true;
                }
                break;
            case "assign":
                if (utils.isElementPresent(assignIcon)) {
                    return true;
                }
                break;
            default:
                System.out.println("Action not found");
                break;
        }
        return false;
    }

    public void chooseLinkAlertToCurentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkAlertToCurentCaseButton);
    }

    public boolean isAlertDetailsPresent() {
        return utils.isElementPresent(alertDetailsHeader);
    }

    public boolean isAlertIdentifierHyperlinkPresent() {
        return utils.isElementPresent(firstAvailableAlert);
    }

    public boolean isAppropriateAlertIdPresent() {
        String path = "//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("alertId") + "')]";
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 360000) {
            driver.navigate().refresh();
            waits.waitForElementVisibility(previousNextButton);
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
        }
        return false;
    }

    public void clickClearButtonToClearSearchCriteria() {
        waits.waitForElementToBeClickableAndClick(clearButton);
    }

    public boolean isAppropriateWarningPresent(String warningId) {
        String path = "//div[contains(text(),'" + warningId + "')]";
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(By.xpath(path));
    }

    public void chooseFirstAlertCheckBoxAllAlertsPage() {
        waits.waitForElementToBeClickableAndClick(firstIndividualCheckboxButton);
    }

    public void assignIconByClickinIcon() {
        waits.waitForElementToBeClickableAndClick(assignIcon);
    }

    public void getAlertIdFromFirstAlert() {
        waits.waitForElementVisibility(firstAlert);
        String alertId = firstAlert.getText();
        scenarioDataContainer.putValue("alertId", alertId);
    }

    public String getAssignment() {
        waits.waitForElementVisibility(getHeader());
        return assignment.getText();
    }

    public boolean isAlertIdentifierClickable() {
        waits.waitForElementVisibility(getHeader());
        return utils.isElementPresent(firstAlert);
    }

    public void fillSearchAssignedToField(String assignment) {
        waits.waitForElementVisibility(assignToTextArea);
        assignToTextArea.clear();
        assignToTextArea.sendKeys(assignment);
    }
}
