package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.AlertDetailsWlmSwiftPage;
import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllAlerts;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.Collections;
import java.util.LinkedList;
import java.util.List;

import static com.netreveal.support.ScenarioDataContainer.Property.*;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//select[contains(@id, \"EIM_AlertsSearch__DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//select[contains(@id, \"WLM_AlertsSearch__DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDownWLM;

    @FindBy(xpath = "//select[contains(@id, \"EIM_AlertsSearch__SOURCE_SYSTEM\")]")
    private WebElement alertSourceDropDown;

    @FindBy(xpath = "//select[contains(@id, \"WLM_AlertsSearch__SOURCE_SYSTEM\")]")
    private WebElement alertSourceDropDownWLM;

    @FindBy(xpath = "//select[contains(@id, \"EIM_AlertsSearch__ORGUNIT_ID\")]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//input[contains(@id, \"EIM_AlertsSearch__EIM_SMAlertScenario\")]")
    private WebElement scenarioTextbox;

    @FindBy(xpath = "//a[contains(@id, \"EIM__AllAlerts_SupplementaryAttr\")]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//a[contains(@id, \"WLM_AlertsSearch_SupplementaryAttr\")]")
    private WebElement getSupplementaryAttributesLabelWLM;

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

    @FindBy(id = "EIM_AlertsSearch__EIM_SearchAlertCreatedBetween__FROM")
    private WebElement createdBetweenFromTextbox;

    @FindBy(id = "WLM_AlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM")
    private WebElement createdBetweenFromTextboxWLM;

    @FindBy(id = "EIM_AlertsSearch__EIM_SearchAlertId")
    private WebElement genericAlertIdTextBox;

    @FindBy(id = "WLM_AlertsSearch__WLM_AlertsSearch_AlertID")
    private WebElement wlmAlertIdTextBox;

    @FindBy(xpath = "//select[contains(@id,\"EIM_AlertsSearch__ACTIVE_FLAG\")]")
    private WebElement activeInactiveDropDown;

    @FindBy(xpath = "//select[contains(@id,\"WLM_AlertsSearch__ACTIVE_FLAG\")]")
    private WebElement activeInactiveDropDownWLM;

    @FindBy(xpath = "//select[contains(@id,\"EIM_AlertsSearch__STATUS_ID\")]")
    private WebElement statusDropDown;

    @FindBy(xpath = "//select[contains(@id,\"WLM_AlertsSearch__STATUS_ID\")]")
    private WebElement statusDropDownWLM;

    @FindBy(xpath = "//select[contains(@id,\"WLM_AlertsSearch__AT_DATASOURCE_ID\")]")
    private WebElement dataSourceDropDownWLM;

    @FindBy(xpath = "//table[contains(@id,\"EIM_AlertsSearchResult_interactiveListTable\")]/tbody")
    private WebElement genericViewTable;

    @FindBy(xpath = "//table[contains(@id,\"WLM_AlertsSearchResults_interactiveListTable\")]/tbody")
    private WebElement wlmViewTable;

    @FindBy(xpath = "//table[contains(@id,\"EIM_AlertsSearchResult_interactiveListTable_previous\")]")
    private WebElement previousPageGeneric;

    @FindBy(xpath = "//table[contains(@id,\"WLM_AlertsSearchResults_interactiveListTable_previous\")]")
    private WebElement previousPageWlm;

    @FindBy(xpath = "//table[contains(@id,\"EIM_AlertsSearchResult_interactiveListTable_next\")]")
    private WebElement nextPageGeneric;

    @FindBy(xpath = "//table[contains(@id,\"WLM_AlertsSearchResults_interactiveListTable_next\")]")
    private WebElement nextPageWlm;

    @FindBy(xpath = "//table[contains(@id,\"WLM_AlertsSearchResults_interactiveListTable_processing\")]")
    private WebElement processingFieldWlm;

    @FindBy(xpath = "//table[contains(@id,\"EIM_AlertsSearchResult_interactiveListTable_processing\")]")
    private WebElement processingFieldGeneric;

    @FindBy(xpath = "//span[contains(@id,\"NORD_EIM_AlertsSearchResultEIM_Nutto_MyAlertCreateNewCaseLinkAlert\")]")
    private WebElement linkToANewCaseButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"NORDWLM_AlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert\")]")
    private WebElement linkToANewCaseButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"NORD_EIM_AlertsSearchResultEIM_MyAlert_LinkToExistingCase\")]")
    private WebElement linkToAnExistingCaseButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"NORDWLM_AlertsSearchResultsEIM_MyAlert_LinkToExistingCase\")]")
    private WebElement linkToAnExistingCaseButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"NORD_EIM_AlertsSearchResultEIM_LinkAlertToCurrentCase\")]")
    private WebElement linkToTheCurrentCaseButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"NORDWLM_AlertsSearchResultsEIM_LinkAlertToCurrentCase\")]")
    private WebElement linkToTheCurrentCaseButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"NORD_EIM_AlertsSearchResultEIM__AlertsList_AddNote_Popup\")]")
    private WebElement addNoteButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"NORDWLM_AlertsSearchResultsEIM__AlertsList_AddNote_Popup\")]")
    private WebElement addNoteButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"NORD_EIM_AlertsSearchResultEIM_MyAlert_Email\")]")
    private WebElement sendEmailButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"NORDWLM_AlertsSearchResultsEIM_MyAlert_Email\")]")
    private WebElement sendEmailButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"NORD_EIM_AlertsSearchResultEIM_AlertSearchNotify\")]")
    private WebElement sendNotificationButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"NORDWLM_AlertsSearchResultsEIM_AlertSearchNotify\")]")
    private WebElement sendNotificationButtonWlm;

    @FindBy(xpath = "//span[contains(@id,\"NORD_EIM_AlertsSearchResultEIM_CreateNewTask\")]")
    private WebElement createNewTaskButtonGeneric;

    @FindBy(xpath = "//span[contains(@id,\"NORDWLM_AlertsSearchResultsEIM_CreateNewTask\")]")
    private WebElement createNewTaskButtonWlm;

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
    @FindBy(xpath = "//td[contains(@id,\"WLM_AlertsSearchResults_interactiveListTable_WLM_MessageIDSearch_"
            + "filterCell\")]")
    private WebElement messageIdTextBoxWLM;

    @FindBy(xpath = "//a[@class='fg-button ui-button ui-state-default next ui-state-disabled']")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//a[@class='fg-button ui-button ui-state-default previous ui-state-disabled']")
    private WebElement previousPageDisabled;

    public void clickSearch() {
        searchButton.click();
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        WebElement alertsTable = getAlertsTableByView(getActualViewName());
        waitForProcessingToFinish();
        waits.waitForElementVisibility(alertsTable);
        return alertsTable.findElements(By.xpath(".//tr"));
    }

    public boolean isAnyAlertDisplayed() {
        WebElement alertsTable = getAlertsTableByView(getActualViewName());
        waitForProcessingToFinish();
        waits.waitForElementVisibility(alertsTable);
        return utils.isElementPresent(By.xpath("//tr[1]/td[contains(@class, \"ALERT_IDENTIFIER\")]/a"));
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void fillAllAlertsFields(AllAlerts allAlerts) {
        showPossibleViewsButton.click();
        genericViewButton.click();
        supplementaryAttributesLabel.click();
        waits.waitForElementVisibility(typeSubTypeDropDown);
        selectElementByVisibleText(typeSubTypeDropDown, allAlerts.getTypeSubType());
        selectElementByVisibleText(alertSourceDropDown, allAlerts.getAlertSource());
        allAlerts.fillTextField(createdBetweenFromTextbox, allAlerts.getCreatedBetweenFrom());
        selectElementByVisibleText(activeInactiveDropDown, allAlerts.getActiveInactive());
        selectElementByVisibleText(statusDropDown, allAlerts.getStatus());
    }

    public void fillAllAlertsFieldsWLM(AllAlerts allAlerts) {
        getSupplementaryAttributesLabelWLM.click();
        waits.waitForElementVisibility(typeSubTypeDropDownWLM);
        waits.waitForElementVisibility(messageIdTextBoxWLM);
        selectElementByVisibleText(typeSubTypeDropDownWLM, allAlerts.getTypeSubType());
        selectElementByVisibleText(alertSourceDropDownWLM, allAlerts.getAlertSource());
        allAlerts.fillTextField(createdBetweenFromTextboxWLM, allAlerts.getCreatedBetweenFrom());
        selectElementByVisibleText(activeInactiveDropDownWLM, allAlerts.getActiveInactive());
        selectElementByVisibleText(statusDropDownWLM, allAlerts.getStatus());
        selectElementByVisibleText(dataSourceDropDownWLM, allAlerts.getDataSource());
        allAlerts.fillTextField(messageIdTextBoxWLM, allAlerts.getMessageId());
    }

    public String getActualViewName() {
        waits.waitForElementVisibility(viewButton);
        return viewButton.getText();
    }

    public void changeView(String viewName) {
        waits.waitForElementVisibility(viewButton);
        if (!getActualViewName().contains(viewName)) {
            showPossibleViewsButton.click();
            switch (viewName) {
                case "Generic":
                    waits.waitForElementToBeClickable(genericViewButton);
                    genericViewButton.click();
                    break;
                case "Watch List Manager":
                    waits.waitForElementToBeClickable(watchListManagerViewButton);
                    watchListManagerViewButton.click();
                    break;
                default:
                    System.out.println("Available views: Generic, Watch List Manager");
                    break;
            }
        }
    }

    public boolean checkIfElementIsPresent(String viewName, String actionButtonName) {
        boolean isPresent;
        switch (viewName) {
            case "Generic":
                isPresent = checkIfElementIsPresentGenericView(actionButtonName);
                break;
            case "Watch List Manager":
                isPresent = checkIfElementIsPresentWlmView(actionButtonName);
                break;
            default:
                isPresent = checkIfElementIsPresentToolbar(actionButtonName);
                break;
        }
        return isPresent;
    }

    private boolean checkIfElementIsPresentGenericView(String element) {
        boolean isPresent = false;
        switch (element) {
            case "Link to a new Case":
                isPresent = utils.isElementPresent(linkToANewCaseButtonGeneric);
                break;
            case "Link to an existing Case":
                isPresent = utils.isElementPresent(linkToAnExistingCaseButtonGeneric);
                break;
            case "Link to the current Case":
                isPresent = utils.isElementPresent(linkToTheCurrentCaseButtonGeneric);
                break;
            case "Add Note":
                isPresent = utils.isElementPresent(addNoteButtonGeneric);
                break;
            case "Send Email":
                isPresent = utils.isElementPresent(sendEmailButtonGeneric);
                break;
            case "Send Notification":
                isPresent = utils.isElementPresent(sendNotificationButtonGeneric);
                break;
            case "Create new Task":
                isPresent = utils.isElementPresent(createNewTaskButtonGeneric);
                break;
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task");
        }
        return isPresent;
    }

    private boolean checkIfElementIsPresentWlmView(String element) {
        boolean isPresent = false;
        switch (element) {
            case "Link to a new Case":
                isPresent = utils.isElementPresent(linkToANewCaseButtonWlm);
                break;
            case "Link to an existing Case":
                isPresent = utils.isElementPresent(linkToAnExistingCaseButtonWlm);
                break;
            case "Link to the current Case":
                isPresent = utils.isElementPresent(linkToTheCurrentCaseButtonWlm);
                break;
            case "Add Note":
                isPresent = utils.isElementPresent(addNoteButtonWlm);
                break;
            case "Send Email":
                isPresent = utils.isElementPresent(sendEmailButtonWlm);
                break;
            case "Send Notification":
                isPresent = utils.isElementPresent(sendNotificationButtonWlm);
                break;
            case "Create new Task":
                isPresent = utils.isElementPresent(createNewTaskButtonWlm);
                break;
            default:
                System.out.println("Available actions: Link to a new Case, Link to an existing Case, "
                        + "Link to the current Case, Add Note, Send Email, Send Notification, Create new Task");
        }
        return isPresent;
    }

    private boolean checkIfElementIsPresentToolbar(String element) {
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

    public void waitForProcessingToFinish() {
        try {
            switch (getActualViewName()) {
                case "View: Generic":
                    waits.waitForElementVisibility(processingFieldGeneric, 15);
                    waits.waitForElementInvisibility(processingFieldGeneric);
                    break;
                case "View: Watch List Manager":
                    waits.waitForElementVisibility(processingFieldWlm, 15);
                    waits.waitForElementInvisibility(processingFieldWlm);
                    break;
                default:
                    break;
            }
        } catch (Exception ignored) {
        }
    }

    private String getAlertStatusByView(String viewName) {
        String xPath = "";
        switch (viewName) {
            case "View: Generic":
                xPath = ".//td[12]";
                break;
            case "View: Watch List Manager":
                xPath = ".//td[10]";
                break;
            default:
                System.out.println("Available views: Generic, Watch List Manager");
                break;
        }
        return xPath;
    }

    private WebElement getAlertsTableByView(String viewName) {
        WebElement alertsTable;
        switch (viewName) {
            case "View: Generic":
                waits.waitForElementVisibility(genericViewTable);
                alertsTable = genericViewTable;
                break;
            case "View: Watch List Manager":
                waits.waitForElementVisibility(wlmViewTable);
                alertsTable = wlmViewTable;
                break;
            default:
                waits.waitForElementVisibility(genericViewTable);
                alertsTable = genericViewTable;
                break;
        }
        return alertsTable;
    }

    private WebElement getNextPageButtonByView(String viewName) {
        WebElement nextPageButton;
        switch (viewName) {
            case "View: Generic":
                nextPageButton = nextPageGeneric;
                break;
            case "View: Watch List Manager":
                nextPageButton = nextPageWlm;
                break;
            default:
                System.out.println("Available views: Generic, Watch List Manager");
                nextPageButton = nextPageGeneric;
                break;
        }
        return nextPageButton;
    }

    private WebElement getPreviousPageButtonByView(String viewName) {
        WebElement nextPageButton;
        switch (viewName) {
            case "View: Generic":
                nextPageButton = previousPageGeneric;
                break;
            case "View: Watch List Manager":
                nextPageButton = previousPageWlm;
                break;
            default:
                System.out.println("Available views: Generic, Watch List Manager");
                nextPageButton = nextPageGeneric;
                break;
        }
        return nextPageButton;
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
        WebElement alertsTable = getAlertsTableByView(viewName);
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
                getNextPageButtonByView(viewName).click();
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
            findUnlockedAlert(getActualViewName());
            waits.waitForElementVisibility(By.xpath("//h1[contains(text(), \"EIM:\")]"));
            if (utils.isElementPresent(By.xpath("//div[@class='warning']"))) {
                driver.findElement(By.xpath("//img[contains(@src, \"back.png\")]")).click();
            } else {
                found = true;
            }
        }
    }

    private void findUnlockedAlert(String viewName) {
        WebElement alertsTable = getAlertsTableByView(viewName);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i))) {
                tableRows.get(i).findElement(By.xpath(".//td[3]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                getNextPageButtonByView(viewName).click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    private boolean isAlertUnlocked(WebElement row) {
        return row.findElements(By.xpath(".//td[2]//img")).isEmpty();
    }

    private boolean isAlertChecked(int rowNum) {
        return utils.isElementPresent(By.xpath("//tr[" + rowNum + "][contains(@class,\"DTTT_selected selected\")]"));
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
        String viewName = getActualViewName();
        WebElement alertsTable = getAlertsTableByView(viewName);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i)) & !isAlertAssignedToGivenAssignee(tableRows.get(i), assigneeName)
                    & !isAlertChecked(i + 1)) {
                tableRows.get(i).findElement(By.xpath(".//td[1]")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                getNextPageButtonByView(viewName).click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void massAssignClick(String actionLinkName) {
        WebElement action = driver.findElement(By.linkText(actionLinkName));
        waits.waitForElementToBeClickable(action);
        action.click();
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
                getPreviousPageButtonByView(getActualViewName()).click();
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
        String viewName = getActualViewName();
        WebElement alertsTable = getAlertsTableByView(viewName);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        String assignedTo = "";
        for (int i = 0; i < tableRows.size(); i++) {
            if (tableRows.get(i).findElement(By.xpath(".//td[3]/a")).getText().contains(alertId)) {
                assignedTo = tableRows.get(i).findElement(By.xpath(".//td[7]")).getText();
                break;
            } else if (i == tableRows.size() - 1) {
                getNextPageButtonByView(viewName).click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
        return assignedTo;
    }

    public String getAssignedAlertStatus(String alertId) {
        String viewName = getActualViewName();
        WebElement alertsTable = getAlertsTableByView(viewName);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        String status = "";
        for (int i = 0; i < tableRows.size(); i++) {
            if (tableRows.get(i).findElement(By.xpath(".//td[3]/a")).getText().contains(alertId)) {
                status = tableRows.get(i).findElement(By.xpath(getAlertStatusByView(viewName))).getText();
                break;
            } else if (i == tableRows.size() - 1) {
                getNextPageButtonByView(viewName).click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
        return status;
    }

    public void assignAnAlertToMe() {
        waitForProcessingToFinish();
        findUnlockedAlertWithAssignToMe();
    }

    private void findUnlockedAlertWithAssignToMe() {
        String viewName = getActualViewName();
        WebElement alertsTable = getAlertsTableByView(viewName);
        List<WebElement> tableRows = alertsTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isAlertUnlocked(tableRows.get(i)) & !isAlertAssigned(tableRows.get(i))) {
                tableRows.get(i).findElement(By.xpath(".//td[7]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                getNextPageButtonByView(viewName).click();
                waitForProcessingToFinish();
                tableRows = alertsTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    private boolean isAlertAssigned(WebElement row) {
        return row.findElements(By.xpath(".//td[7]/a")).isEmpty();
    }

    public boolean isAnyAlertWithGivenStatusPresent(String status) {
        waits.waitForElementVisibility(getAlertsTableByView(getActualViewName()));
        boolean isPresent = true;
        while (driver.findElements(By.xpath("//td[contains(text(),\"" + status + "\")]")).isEmpty()) {
            if (!utils.isElementPresent(nextPageDisabled)) {
                getNextPageButtonByView(getActualViewName()).click();
                waitForProcessingToFinish();
            } else {
                isPresent = false;
                break;
            }
        }
        return isPresent;
    }

    public void searchForAnAlertByAlreadyStoredIdWlmView() throws Exception {
        waits.waitForElementVisibility(typeSubTypeDropDownWLM);
        wlmAlertIdTextBox.sendKeys(ScenarioDataContainer.getInstance().getValue(alertId));
        selectElementByVisibleText(activeInactiveDropDownWLM, "");
        selectElementByVisibleText(typeSubTypeDropDownWLM, "");
        selectElementByVisibleText(alertSourceDropDownWLM, "");
        searchButton.click();
    }
}