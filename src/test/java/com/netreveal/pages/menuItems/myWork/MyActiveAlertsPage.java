package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.MyAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.TimeoutException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.FindBys;

import java.util.List;
import java.util.stream.Collectors;

public class MyActiveAlertsPage extends CommonNetRevealPage<MyActiveAlertsPage> {
    @FindBy(xpath = "//span[contains(@id,'EIM__AlertsList_AddNote_Popup')]")
    private WebElement attachNewNoteButton;

    @FindBy(xpath = "//input[@name='ALERT_IDENTIFIER']")
    private WebElement alertIdTextBox;

    @FindBy(xpath = "//select[contains(@id, 'AlertsSearch__SOURCE_SYSTEM')]")
    private WebElement alertSourceDropDown;

    @FindBy(xpath = "//table[contains(@id,'interactiveListTable')]/tbody")
    private WebElement alertsTable;

    @FindBy(xpath = "//span[contains(@id,'AssignAlert')]")
    private WebElement assignButton;

    @FindBy(xpath = "//select[contains(@id, 'REASON_GROUP')]")
    private WebElement checksDropdown;

    @FindBy(xpath = "//span[contains(@class, 'SectionDivider ') and contains(text(), 'Core Attributes')]")
    private WebElement coreAttributesLabel;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1686')]")
    private WebElement createNewAlertButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1684')]")
    private WebElement createNewCaseButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'EIM_CreateNewTask')]")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//input[contains(@id, 'MyAlertsSearch')][contains(@id, 'CreatedBetween__FROM')]")
    private WebElement createdBetweenFrom;

    @FindBy(id = "EIM_MyAlertsSearch__EIM_SearchMyAlertCreatedBetween__FROM")
    private WebElement createdBetweenFromGeneric;

    @FindBy(id = "WLM_MyAlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM")
    private WebElement createdBetweenFromWlm;

    @FindBy(xpath = "//select[@name='AT_DATASOURCE_ID']")
    private WebElement dataSourceDropDownWlm;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'ALERT_IDENTIFIER')]/a")
    private WebElement firstAlertIdentifierInAlertsTable;

    @FindBy(xpath = "//span[contains(@id, 'EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Toolbar_"
            + "Item_ContextSwitch_Alert')]")
    private WebElement genericViewButton;

    @FindBy(xpath = "//span[contains(@id,'CreateNewCaseLinkAlert')]//img")
    private WebElement linkToANewCaseButton;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCaseLinkAlert')]/img")
    private WebElement linkToANewCaseDropdownArrow;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCaseLinkAlert')][@title='AML']")
    private WebElement linkToANewCaseAmlOption;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCaseLinkAlert')][contains(@title,'Banking')]")
    private WebElement linkToANewCaseAmlCorrespondentBankingOption;

    @FindBy(xpath = "//a[contains(@id,'CreateNewCaseLinkAlert')][contains(@title,'Activity')]")
    private WebElement linkToANewCaseAmlSuspiciousActivityOption;

    @FindBy(xpath = "//span[contains(@id,'LinkToExistingCase')]")
    private WebElement linkToAnExistingCaseButton;

    @FindBy(xpath = "//span[contains(@id,'LinkAlertToCurrentCase')]")
    private WebElement linkToTheCurrentCaseButton;

    @FindBy(xpath = "//a[contains(@id, 'LinkedTo')]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//a[@class='minMaxButton' and @title='Maximise']")
    private WebElement maximiseButton;

    @FindBy(xpath = "//input[@name='AT_MESSAGE_IDENTIFIER']")
    private WebElement messageIdTextBoxWlm;

    @FindBy(className = "minMaxButton")
    private WebElement minMaxButton;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1688')]")
    private WebElement myAlertsButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1683')]")
    private WebElement myCasesButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1690')]")
    private WebElement myNotificationsButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1685')]")
    private WebElement myTasksButtonToolbar;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextPage;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')][contains(@class,'disabled')]")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//select[@name='ORGUNIT_ID' and contains(@id, 'ORGUNIT_ID')]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBys(@FindBy(xpath = "//td[contains(@class,'ORGUNIT')]"))
    private List<WebElement> orgUnitValuesInAlertsTable;

    @FindBy(xpath = "//select[contains(@id, 'AlertsSearch__ORGUNIT_ID')]")
    private WebElement organizationUnitDropdown;

    @FindBy(xpath = "//a[contains(@id, 'EIM_FilterMyAlertsDetails') or contains(@id, 'WLM_AlertsSearch_CoreAttr_"
            + "Static')]//img[contains(@src, 'plus')]")
    private WebElement revealCoreAttrButton;

    @FindBy(xpath = "//a[contains(@id, 'Linked')]//img[contains(@src, 'plus')]")
    private WebElement revealLinkedToButton;

    @FindBy(xpath = "//a[contains(@id, 'SupplementaryAttr')]//img[contains(@src, 'plus')]")
    private WebElement revealSuppAttrButton;

    @FindBy(xpath = "//input[@name='SCENARIO']")
    private WebElement scenarioTextboxGeneric;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//div[contains(@id, \"outerSection\") and contains(@id, \"MyAlertsSearch\")"
            + " and not(contains(@id, \"Results\"))]")
    private WebElement searchMyAlertsSection;

    @FindBy(xpath = "//span[contains(@id,'EIM_MyAlert_Email')]")
    private WebElement sendEmailButton;

    @FindBy(xpath = "//span[contains(@id,'SendNotification')]")
    private WebElement sendNotificationButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//span[contains(@class, 'ddbutton_menu  iconbutton iconbuttonTopLevel')]//a[contains"
            + "(@id, 'dd_icon')]")
    private WebElement showPossibleViewsButton;

    @FindBy(xpath = "//select[contains(@id, 'STATUS_ID')]")
    private WebElement statusDropDownGeneric;

    @FindBy(xpath = "//a[contains(@id, 'SupplementaryAttr')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//select[contains(@id, 'DOMAIN')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//span[contains(@id, 'EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert')]")
    private WebElement viewButton;

    @FindBy(xpath = "//span[contains(@id, 'EIM_buttonSection_14_context_alertWLM_ContextSwitch_Alert_WLMEIM_Toolbar_"
            + "Item_ContextSwitch_Alert')]")
    private WebElement watchListManagerViewButton;

    @FindBy(xpath = "//div[@class='success' and contains(text(), 'Workflow action completed')]")
    private WebElement workflowActionCompletedNotification;

    public static MyActiveAlertsPage initMyActiveAlertsPage() {
        return new MyActiveAlertsPage().get();
    }

    public String getActualViewName() {
        waits.waitForElementVisibility(alertsTable);
        if (utils.isElementPresent(viewButton)) {
            return viewButton.getText();
        }
        return "View button not found";
    }

    public void changeView(String viewName) {
        waits.waitForElementVisibility(alertsTable);
        if (utils.isElementPresent(viewButton) && !getActualViewName().equals("View: " + viewName)) {
            showPossibleViewsButton.click();
            switch (viewName) {
                case "Generic":
                    waits.waitForElementToBeClickableAndClick(genericViewButton);
                    break;
                case "Watch List Manager":
                    waits.waitForElementToBeClickableAndClick(watchListManagerViewButton);
                    break;
                default:
                    System.out.println("Available views: Generic, Watch List Manager");
                    break;
            }
        }
    }

    /**
     * Available actions:
     * Link to a new Case, Link to an existing Case, Link to the current Case,
     * Add Note, Send Email, Send Notification, Create new Task, Assign
     */
    public boolean checkIfElementIsPresent(String element) {
        boolean isPresent = false;
        switch (element) {
            case "Link to a new Case":
                isPresent = utils.isElementPresent(linkToANewCaseButton);
                break;
            case "Link to an existing Case":
                isPresent = utils.isElementPresent(linkToAnExistingCaseButton);
                break;
            case "Link to the current Case":
                isPresent = utils.isElementPresent(linkToTheCurrentCaseButton);
                break;
            case "Attach new Note":
                isPresent = utils.isElementPresent(attachNewNoteButton);
                break;
            case "Send Email":
                isPresent = utils.isElementPresent(sendEmailButton);
                break;
            case "Send Notification":
                isPresent = utils.isElementPresent(sendNotificationButton);
                break;
            case "Create new Task":
                isPresent = utils.isElementPresent(createNewTaskButton);
                break;
            case "Assign":
                isPresent = utils.isElementPresent(assignButton);
                break;
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task, Assign");
        }
        return isPresent;
    }

    /**
     *
     */
    public boolean checkIfElementIsPresentToolbar(String element) {
        boolean isPresent = false;
        switch (element) {
            case "My Cases":
                isPresent = utils.isElementPresent(myCasesButtonToolbar);
                break;
            case "My Alerts":
                isPresent = utils.isElementPresent(myAlertsButtonToolbar);
                break;
            case "My Tasks":
                isPresent = utils.isElementPresent(myTasksButtonToolbar);
                break;
            case "My Notifications":
                isPresent = utils.isElementPresent(myNotificationsButtonToolbar);
                break;
            case "Create New Case":
                isPresent = utils.isElementPresent(createNewCaseButtonToolbar);
                break;
            case "Create New Alert":
                isPresent = utils.isElementPresent(createNewAlertButtonToolbar);
                break;
            default:
                System.out.println("Available buttons: My Cases, My Alerts, My Tasks, My Notifications, "
                        + "Create New Case, Create New Alert");
        }
        return isPresent;
    }

    /**
     * Available actions:
     * Link to a new Case, Link to an existing Case, Link to the current Case,
     * Add Note, Send Email, Send Notification, Create new Task, Assign
     */
    public void performMassActionInMatchingAlertsSection(String element) {
        switch (element) {
            case "Link to a new Case":
                waits.waitForElementToBeClickableAndClick(linkToANewCaseButton);
                break;
            case "Link to a new Case: AML":
                waits.waitForElementToBeClickableAndClick(linkToANewCaseDropdownArrow);
                waits.waitForElementToBeClickableAndClick(linkToANewCaseAmlOption);
                break;
            case "Link to a new Case: AML - Corresponding Banking":
                waits.waitForElementToBeClickableAndClick(linkToANewCaseDropdownArrow);
                waits.waitForElementToBeClickableAndClick(linkToANewCaseAmlCorrespondentBankingOption);
                break;
            case "Link to a new Case: AML - Suspicious Activity":
                waits.waitForElementToBeClickableAndClick(linkToANewCaseDropdownArrow);
                waits.waitForElementToBeClickableAndClick(linkToANewCaseAmlSuspiciousActivityOption);
                break;
            case "Link to an existing Case":
                waits.waitForElementToBeClickableAndClick(linkToAnExistingCaseButton);
                break;
            case "Link to the current Case":
                waits.waitForElementToBeClickableAndClick(linkToTheCurrentCaseButton);
                break;
            case "Attach new Note":
                waits.waitForElementToBeClickableAndClick(attachNewNoteButton);
                break;
            case "Send Email":
                waits.waitForElementToBeClickableAndClick(sendEmailButton);
                break;
            case "Send Notification":
                waits.waitForElementToBeClickableAndClick(sendNotificationButton);
                break;
            case "Create new Task":
                waits.waitForElementToBeClickableAndClick(createNewTaskButton);
                break;
            case "Assign":
                waits.waitForElementToBeClickableAndClick(assignButton);
                break;
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task, Assign");
        }
    }

    public boolean isAnyAlertWithGivenStatusPresent(String status) {
        waits.waitForElementVisibility(alertsTable);
        boolean isPresent = true;
        while (driver.findElements(By.xpath("//td[contains(text(),\"" + status + "\")]")).isEmpty()) {
            if (!utils.isElementPresent(nextPageDisabled)) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
            } else {
                isPresent = false;
                break;
            }
        }
        return isPresent;
    }

    public void fillSearchMyAlertsFields(MyAlerts myAlerts) {
        utils.maximiseSection(searchMyAlertsSection);
        openCoreAttributesSection();
        openSupplementaryAttributesSection();
        openLinkedToSection();
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(typeSubTypeDropDown, myAlerts.getTypeSubType());
        utils.fillTextField(createdBetweenFrom, myAlerts.getCreatedBetweenFrom());
        if (utils.isElementPresent(statusDropDownGeneric)) {
            utils.selectElementByVisibleText(statusDropDownGeneric, myAlerts.getStatus());
        }
        utils.selectElementByVisibleText(alertSourceDropDown, myAlerts.getAlertSource());
        utils.fillTextField(alertIdTextBox, myAlerts.getAlertId());
        if (utils.isElementPresent(dataSourceDropDownWlm)) {
            utils.selectElementByVisibleText(dataSourceDropDownWlm, myAlerts.getDataSource());
            utils.fillTextField(messageIdTextBoxWlm, myAlerts.getMessageId());
        }
        searchButton.click();
        utils.waitForTableProcessingToFinish();
    }

    private void openLinkedToSection() {
        if (utils.isElementPresent(revealLinkedToButton)) {
            revealLinkedToButton.click();
        }
    }

    private void openCoreAttributesSection() {
        waits.waitForElementVisibility(coreAttributesLabel);
        if (utils.isElementPresent(revealCoreAttrButton)) {
            revealCoreAttrButton.click();
        }
    }


    private void openSupplementaryAttributesSection() {
        try {
            waits.waitForElementVisibility(supplementaryAttributesLabel);
            if (utils.isElementPresent(revealSuppAttrButton)) {
                revealSuppAttrButton.click();
            }
        } catch (TimeoutException ex) {
            System.out.println("Supplementary attributes is not shown");
        }
    }

    public void checkIfWorkflowActionWasSuccessfullyCompleted() {
        waits.waitForElementVisibility(workflowActionCompletedNotification);
    }

    public void checkAlertUnlocked() {
        waits.waitForElementVisibility(alertsTable, 10);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i)) & !isAlertChecked(i + 1)) {
                tableRows.get(i).findElement(By.xpath(".//td[1]")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    private boolean isAlertUnlocked(WebElement row) {
        return row.findElements(By.xpath(".//td[2]//img")).isEmpty();
    }

    private boolean isAlertChecked(int rowNum) {
        return utils.isElementPresent(By.xpath("//tr[" + rowNum + "][contains(@class,'DTTT_selected selected')]"));
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        //workaround:
        if (minMaxButton.getAttribute("title").equals("Minimise")) {
            minMaxButton.click();
        }
        //original version:
        //if (utils.isElementPresent(maximiseButton)) {
        //    maximiseButton.click();
        //}
        if (getActualViewName().contains("Watch List Manager")) {
            waits.waitForElementToBeClickableAndClick(revealSuppAttrButton);
        }
        waits.waitForElementToBeClickable(orgUnitDropdown);
    }

    public void showOrgUnitColumn() {
        if (!utils.isElementPresent(orgUnitTextField)) {
            waits.waitForElementToBeClickableAndClick(showHideColumnsButton);
            waits.waitForElementToBeClickableAndClick(orgUnitButtonOnShowHideColumnsList);
            utils.waitForTableProcessingToFinish();
        }
    }

    public void filterAlertsByOrgUnit(String orgUnit) {
        utils.filterSearchResults(orgUnitTextField, orgUnit);
    }

    private boolean doAlertsOnCurrentPageContainGivenOrgUnit(String orgUnit) {
        return orgUnitValuesInAlertsTable.stream().map(WebElement::getText)
                .allMatch(currentOrgUnit -> currentOrgUnit.contains(orgUnit));
    }

    public boolean doAllAlertsContainGivenOrgUnit(String orgUnit) {
        boolean orgUnitsMatch = false;
        waits.waitForElementVisibility(alertsTable);
        utils.waitForTableProcessingToFinish();
        while (utils.isElementPresent(firstAlertIdentifierInAlertsTable)) {
            if (!doAlertsOnCurrentPageContainGivenOrgUnit(orgUnit)) {
                break;
            }
            if (!utils.isElementPresent(nextPageDisabled)) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
            } else {
                orgUnitsMatch = true;
                break;
            }
        }
        return orgUnitsMatch;
    }

    private void findUnlockedAlert() {
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i))) {
                tableRows.get(i).findElement(By.xpath(".//td[3]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void openUnlockedAlertFromMyAlertsScreen() {
        utils.waitForTableProcessingToFinish();
        boolean found = false;
        while (!found) {
            findUnlockedAlert();
            waits.waitForElementVisibility(By.xpath("//h1[contains(text(), 'EIM:')]"));
            if (utils.isElementPresent(By.xpath("//div[@class='warning']"))) {
                driver.findElement(By.xpath("//img[contains(@src, 'back.png')]")).click();
            } else {
                found = true;
            }
        }
    }

    public List<String> getOrganizationUnitDropdownOptions() {
        utils.maximiseSection(searchMyAlertsSection);
        waits.waitForElementVisibility(organizationUnitDropdown);
        return utils.getDropdownOptionsAsStrings(organizationUnitDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getChecksDropdownOptions() {
        utils.maximiseSection(searchMyAlertsSection);
        openSupplementaryAttributesSection();
        waits.waitForElementVisibility(checksDropdown);
        return utils.getDropdownOptionsAsStrings(checksDropdown, (option) -> !option.isEmpty());
    }

    public boolean isAnyAlertDisplayed() {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(alertsTable);
        return utils.isElementPresent(By.xpath("//tr[1]/td[contains(@class, 'ALERT_IDENTIFIER')]/a"));
    }

    public List<String> getDataSourceDropdownOptions() throws InterruptedException {
        utils.maximiseSection("Search My Alerts");
        openSupplementaryAttributesSection();
        waits.waitForElementVisibility(dataSourceDropDownWlm);
        return utils.getDropdownOptionsAsStrings(dataSourceDropDownWlm, (option) -> !option.isEmpty());
    }

    public List<String> getDropdownOptions(String dropdown) {
        openSupplementaryAttributesSection();
        switch (dropdown.toLowerCase()) {
            case "organization unit":
            case "organisation unit":
                waits.waitForElementVisibility(organizationUnitDropdown);
                return utils.getDropdownOptionsAsStrings(organizationUnitDropdown, (option) -> !option.isEmpty());
            case "status filtering column":
                utils.waitForTableProcessingToFinish();
                By filteringStatusDropdownExpander = By.xpath("//input[@title = 'Status']/parent::span/button/span[1]");
                waits.waitForElementToBeClickableAndClick(filteringStatusDropdownExpander);
                By xpath = By.xpath("//input[@title = 'Status']/parent::span/ul/li/a");
                List<WebElement> webElements = driver.findElements(xpath);
                return webElements.stream().map(WebElement::getText).collect(Collectors.toList());
            default:
                System.out.println("\n");
                System.out.println("\n");
                System.out.println(
                        "[ERROR getDropdownOptions()] "
                                + "Incorrect dropdown or dropdown is not supported yet in the switch case statement");
                return null;
        }
    }
}