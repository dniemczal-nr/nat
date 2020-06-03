package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.alertDetailsPages.AlertDetailsWlmSwiftPage;
import com.netreveal.support.AllAlerts;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Collections;
import java.util.LinkedList;
import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//select[contains(@id, \"AlertsSearch__DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//select[contains(@id, \"AlertsSearch__SOURCE_SYSTEM\")]")
    private WebElement alertSourceDropDown;

    @FindBy(xpath = "//select[contains(@id, \"AlertsSearch__ORGUNIT_ID\")]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//input[@name=\"SCENARIO\"]")
    private WebElement scenarioTextboxGeneric;

    @FindBy(xpath = "//input[@name=\"AT_MESSAGE_IDENTIFIER\"]")
    private WebElement messageIdTextBoxWlm;

    @FindBy(xpath = "//a[contains(@id, \"SupplementaryAttr\")]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//a[contains(@id, \"SupplementaryAttr\") and img[contains(@src, \"plus\")]]")
    private WebElement revealSuppAttrButton;

    @FindBy(xpath = "//a[contains(@id, \"LinkedTo\")]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//span[contains(@id, \"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert\")]")
    private WebElement viewButton;

    @FindBy(xpath = "//span[contains(@class, \"ddbutton_menu  iconbutton iconbuttonTopLevel\")]//a[contains"
            + "(@id, \"dd_icon\")]")
    private WebElement showPossibleViewsButton;

    @FindBy(xpath = "//span[contains(@id, \"EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Toolbar_"
            + "Item_ContextSwitch_Alert\")]")
    private WebElement genericViewButton;

    @FindBy(xpath = "//span[contains(@id, \"EIM_buttonSection_14_context_alertWLM_ContextSwitch_Alert_WLMEIM_Toolbar_"
            + "Item_ContextSwitch_Alert\")]")
    private WebElement watchListManagerViewButton;

    @FindBy(xpath = "//input[@name=\"CREATION_TIMESTAMP_FROM\"]")
    private WebElement createdBetweenFromTextbox;

    @FindBy(xpath = "//input[@name=\"ALERT_IDENTIFIER\"]")
    private WebElement alertIdTextBox;

    @FindBy(xpath = "//select[@name=\"ACTIVE_FLAG\"]")
    private WebElement activeInactiveDropDown;

    @FindBy(xpath = "//select[@name=\"STATUS_ID\"]")
    private WebElement statusDropDown;

    @FindBy(xpath = "//select[@name=\"AT_DATASOURCE_ID\"]")
    private WebElement dataSourceDropDownWlm;

    @FindBy(xpath = "//table[contains(@id,\"interactiveListTable\")]/tbody")
    private WebElement alertsTable;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_previous\")]")
    private WebElement previousPage;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_next\")]")
    private WebElement nextPage;

    @FindBy(xpath = "//div[contains(@id,\"interactiveListTable_processing\")]")
    private WebElement processingField;

    @FindBy(xpath = "//span[contains(@id,\"CreateNewCaseLinkAlert\")]//img")
    private WebElement linkToANewCaseButton;

    @FindBy(xpath = "//span[contains(@id,\"LinkToExistingCase\")]")
    private WebElement linkToAnExistingCaseButton;

    @FindBy(xpath = "//span[contains(@id,\"LinkAlertToCurrentCase\")]")
    private WebElement linkToTheCurrentCaseButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM__AlertsList_AddNote_Popup\")]")
    private WebElement addNoteButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_MyAlert_Email\")]")
    private WebElement sendEmailButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_AlertSearchNotify\")]")
    private WebElement sendNotificationButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_CreateNewTask\")]")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1683\")]")
    private WebElement myCasesButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1684\")]")
    private WebElement createNewCaseButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1685\")]")
    private WebElement myTasksButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1686\")]")
    private WebElement createNewAlertButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1688\")]")
    private WebElement myAlertsButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1690\")]")
    private WebElement myNotificationsButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"AssignAlert\")]")
    private WebElement assignButton;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_next\")][contains(@class,\"disabled\")]")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_previous\")][contains(@class,\"disabled\")]")
    private WebElement previousPageDisabled;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'ALERT_IDENTIFIER')]/a")
    private WebElement firstAlertIdentifierInAlertsTable;

    public void clickSearch() {
        searchButton.click();
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        waitForProcessingToFinish();
        waits.waitForElementVisibility(alertsTable);
        return alertsTable.findElements(By.xpath(".//tr"));
    }

    public boolean isAnyAlertDisplayed() {
        waitForProcessingToFinish();
        waits.waitForElementVisibility(alertsTable);
        return utils.isElementPresent(By.xpath("//tr[1]/td[contains(@class, \"ALERT_IDENTIFIER\")]/a"));
    }

    public void fillAllAlertsFields(AllAlerts allAlerts) {
        openSupplementaryAttributesSection();
        openLinkedToSection();
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(activeInactiveDropDown, allAlerts.getActiveInactive());
        utils.selectElementByVisibleText(typeSubTypeDropDown, allAlerts.getTypeSubType());
        utils.fillTextField(createdBetweenFromTextbox, allAlerts.getCreatedBetweenFrom());
        utils.selectElementByVisibleText(statusDropDown, allAlerts.getStatus());
        utils.selectElementByVisibleText(alertSourceDropDown, allAlerts.getAlertSource());
        if (utils.isElementPresent(dataSourceDropDownWlm)) {
            utils.selectElementByVisibleText(dataSourceDropDownWlm, allAlerts.getDataSource());
            utils.fillTextField(messageIdTextBoxWlm, allAlerts.getMessageId());
        }
    }

    public void openLinkedToSection() {
        waits.waitForElementVisibility(By.xpath("//a[contains(@id, 'Linked')]//img"));
        if (utils.isElementPresent(By.xpath("//a[contains(@id, 'Linked')]//img[contains(@src, 'plus')]"))) {
            linkedToLabel.click();
        }
    }

    private void openSupplementaryAttributesSection() {
        waits.waitForElementVisibility(By.xpath("//a[contains(@id, 'Supplementary')]//img"));
        if (utils.isElementPresent(By.xpath("//a[contains(@id, 'Supplementary')]//img[contains(@src, 'plus')]"))) {
            supplementaryAttributesLabel.click();
        }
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
        if (utils.isElementPresent(viewButton) && !getActualViewName().contains(viewName)) {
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
     * Add Note, Send Email, Send Notification, Create new Task
     */
    public boolean checkIfElementIsPresentInMatchingAlertsSection(String element) {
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
            case "Add Note":
                isPresent = utils.isElementPresent(addNoteButton);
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
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task");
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
            case "Link to an existing Case":
                waits.waitForElementToBeClickableAndClick(linkToAnExistingCaseButton);
                break;
            case "Link to the current Case":
                waits.waitForElementToBeClickableAndClick(linkToTheCurrentCaseButton);
                break;
            case "Add Note":
                waits.waitForElementToBeClickableAndClick(addNoteButton);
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

    /**
     * Available actions:
     * My Cases, My Alerts, My Tasks, My Notifications, Create New Case, Create New Alert
     */
    public boolean checkIfElementIsPresentInToolbar(String element) {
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
                System.out.println("Available actions: My Cases, My Alerts, My Tasks, My Notifications, "
                        + "Create New Case, Create New Alert");
        }
        return isPresent;
    }

    public void waitForProcessingToFinish() {
        try {
            waits.waitForElementVisibility(processingField, 15);
            waits.waitForElementInvisibility(processingField);
        } catch (Exception ignored) {
        }
    }

    private String getAlertStatus() {
        return ".//td[contains(@class,\"STATUS\")]";
    }

    public void openUnlockedAlertWithoutOutcome() {
        waitForProcessingToFinish();
        boolean found = false;
        while (!found) {
            findUnlockedAlertWithoutOutcome(getActualViewName());
            waits.waitForElementVisibility(By.xpath("//h1[contains(text(), \"EIM: Alert\")]"));
            if (utils.isElementPresent(By.xpath("//div[@class='warning']"))) {
                driver.findElement(By.xpath("//img[contains(@src, \"back.png\")]")).click();
            } else {
                found = true;
            }
        }
    }

    private void findUnlockedAlertWithoutOutcome(String viewName) {
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i))) {
                tableRows.get(i).findElement(By.xpath(".//td[3]/a")).click();
                if (!AlertDetailsWlmSwiftPage.initAlertDetailsWlmSwiftPage().isAnyOutcomeProvided()) {
                    break;
                } else {
                    driver.findElement(By.xpath("//img[contains(@src, \"back.png\")]")).click();
                    waitForProcessingToFinish();
                    tableRows = alertsTable.findElements(By.xpath(".//tr"));
                }
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void openUnlockedAlertFromAllAlertsScreen() {
        waitForProcessingToFinish();
        boolean found = false;
        while (!found) {
            findUnlockedAlert();
            waits.waitForElementVisibility(By.xpath("//h1[contains(text(), \"EIM:\")]"));
            if (utils.isElementPresent(By.xpath("//div[@class='warning']"))) {
                driver.findElement(By.xpath("//img[contains(@src, \"back.png\")]")).click();
            } else {
                found = true;
            }
        }
    }

    public void clickOnTheFirstVisibleAlertIdentifierInMatchingAlertsSection() {
        waitForProcessingToFinish();
        waits.waitForElementVisibility(alertsTable);
        alertsTable.findElement(By.xpath(".//td[3]/a")).click();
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
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public boolean canUserSeeAssignToMeActionLink() {
        boolean can = true;
        while (driver.findElements(By.linkText("Assign to me")).isEmpty()) {
            if (!utils.isElementPresent(nextPageDisabled)) {
                nextPage.click();
                waitForProcessingToFinish();
            } else {
                can = false;
                break;
            }
        }
        return can;
    }

    private boolean isAlertUnlocked(WebElement row) {
        return row.findElements(By.xpath(".//td[2]//img")).isEmpty();
    }

    private boolean isAlertChecked(int rowNum) {
        return utils.isElementPresent(By.xpath("//tr[" + rowNum + "][contains(@class,\"DTTT_selected selected\")]"));
    }

    private boolean assignToMeActionIsVisible(int rowNum) {
        return utils.isElementPresent(By.xpath("//tr[" + rowNum + "]/td[7]/a"));
    }

    private boolean isAlertAssignedToGivenAssignee(WebElement row, String assigneeName) {
        return row.findElement(By.xpath(".//td[7]")).getText().contains(assigneeName);
    }

    public void checkAlertsUnlockedNotAssignedToGivenAssignee(String assigneeName, int numberOfAlerts) {
        waitForProcessingToFinish();
        scenarioDataContainer.putValue(numberOfAlertsUsed, Integer.toString(numberOfAlerts));
        for (int i = 0; i < numberOfAlerts; i++) {
            checkAlertUnlockedNotAssignedToGivenAssignee(assigneeName);
        }
    }

    public void checkAlertUnlockedNotAssignedToGivenAssignee(String assigneeName) {
        waits.waitForElementVisibility(alertsTable);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i)) & !isAlertAssignedToGivenAssignee(tableRows.get(i), assigneeName)
                    & !isAlertChecked(i + 1)) {
                tableRows.get(i).findElement(By.xpath(".//td[1]")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void checkUnlockedAlert() {
        waits.waitForElementVisibility(alertsTable);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i)) & !isAlertChecked(i + 1)) {
                tableRows.get(i).findElement(By.xpath(".//td[1]")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void checkUnlockedAlerts(int numberOfAlerts) {
        waitForProcessingToFinish();
        scenarioDataContainer.putValue(numberOfAlertsUsed, Integer.toString(numberOfAlerts));
        for (int i = 0; i < numberOfAlerts; i++) {
            checkUnlockedAlert();
        }
    }

    public void saveCheckedAlertsId() throws Exception {
        int alerts = Integer.parseInt(scenarioDataContainer.getValue(numberOfAlertsUsed));
        List<WebElement> checkedRows = listOfCheckedRows();
        List<String> checkedAlertsIds = new LinkedList<>();
        Collections.reverse(checkedRows);
        while (alerts > 0) {
            for (WebElement checkedRow : checkedRows) {
                checkedAlertsIds.add(checkedRow.findElement(By.xpath(".//td[3]")).getText());
                alerts -= 1;
            }
            if (alerts > 0) {
                previousPage.click();
                waitForProcessingToFinish();
                checkedRows = listOfCheckedRows();
                Collections.reverse(checkedRows);
            }
        }
        scenarioDataContainer.putValue(alertsIds, checkedAlertsIds);
    }

    private List<WebElement> listOfCheckedRows() {
        return driver.findElements(By.xpath("//tr[contains(@class,\"DTTT_selected selected\")]"));
    }

    public String getUserAssignedToAlert(String alertId) {
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        String assignedTo = "";
        for (int i = 0; i < tableRows.size(); i++) {
            if (tableRows.get(i).findElement(By.xpath(".//td[3]/a")).getText().contains(alertId)) {
                assignedTo = tableRows.get(i).findElement(By.xpath(".//td[7]")).getText();
                break;
            } else if (i == tableRows.size() - 1) {
                nextPage.click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
        return assignedTo;
    }

    public String getAssignedAlertStatus(String alertId) {
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        String status = "";
        for (int i = 0; i < tableRows.size(); i++) {
            if (tableRows.get(i).findElement(By.xpath(".//td[3]/a")).getText().contains(alertId)) {
                status = tableRows.get(i).findElement(By.xpath(getAlertStatus())).getText();
                break;
            } else if (i == tableRows.size() - 1) {
                nextPage.click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
        return status;
    }

    private void findUnlockedAlertWithAssignToMe() {
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i)) & assignToMeActionIsVisible(i)) {
                alertsTable.findElement(By.xpath(".//tr[" + i + "]/td[7]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void assignAnAlertToMe() {
        waitForProcessingToFinish();
        findUnlockedAlertWithAssignToMe();
    }

    public boolean isAnyAlertWithGivenStatusPresent(String status) {
        waits.waitForElementVisibility(alertsTable);
        boolean isPresent = true;
        while (driver.findElements(By.xpath("//td[contains(text(),\"" + status + "\")]")).isEmpty()) {
            if (!utils.isElementPresent(nextPageDisabled)) {
                nextPage.click();
                waitForProcessingToFinish();
            } else {
                isPresent = false;
                break;
            }
        }
        return isPresent;
    }

    public void searchForAnAlertByAlreadyStoredId() throws Exception {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        alertIdTextBox.sendKeys(ScenarioDataContainer.getInstance().getValue(alertId));
        utils.selectElementByVisibleText(activeInactiveDropDown, "");
        utils.selectElementByVisibleText(typeSubTypeDropDown, "");
        utils.selectElementByVisibleText(alertSourceDropDown, "");
        searchButton.click();
    }

    public String getWarningMessageText() {
        waitForProcessingToFinish();
        waits.waitForElementVisibility(getWarning(), 30);
        return getWarning().getText();
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(organizationUnitDropDown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(organizationUnitDropDown);
    }

    public void locateOrgUnitDropdown() {
        if (utils.isElementPresent(revealSuppAttrButton)) {
            revealSuppAttrButton.click();
        }
        waits.waitForElementToBeClickable(organizationUnitDropDown);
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
        List<String> orgUnitsList = alertsTable.findElements(By.xpath("//td[contains(@class,'ORGUNIT')]")).stream()
                .map(WebElement::getText).collect(Collectors.toList());
        for (String element : orgUnitsList) {
            if (!element.contains(orgUnit)) {
                return false;
            }
        }
        return true;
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
}