package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllAlerts;
import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    @FindBy(id = "main-content")
    private WebElement header;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable")
    private WebElement alertsSearchResultsTable;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_processing")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(id = "EIM_AlertsSearch__DOMAIN_ID")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "WLM_AlertsSearch__DOMAIN_ID")
    private WebElement typeSubTypeDropDownWLM;

    @FindBy(id = "EIM_AlertsSearch__SOURCE_SYSTEM")
    private WebElement alertSourceDropDown;

    @FindBy(id = "WLM_AlertsSearch__SOURCE_SYSTEM")
    private WebElement alertSourceDropDownWLM;

    @FindBy(id = "EIM_AlertsSearch__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "WLM_AlertsSearch__ORGUNIT_ID")
    private WebElement organizationUnitDropDownWLM;

    @FindBy(id = "EIM_AlertsSearch__EIM_SMAlertScenario")
    private WebElement scenarioTextbox;

    @FindBy(id = "EIM__AllAlerts_SupplementaryAttributes")
    private WebElement supplementaryAttributesLabel;

    @FindBy(id = "WLM_AlertsSearch_SupplementaryAttr_Static")
    private WebElement getSupplementaryAttributesLabelWLM;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0_spanicon")
    private WebElement viewButton;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0_dd_icon")
    private WebElement showPossibleViewsButton;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Toolbar_Item_ContextSwitch_Alert1_"
            + "spanicon")
    private WebElement genericViewButton;

    @FindBy(id = "EIM_buttonSection_14_context_alertWLM_ContextSwitch_Alert_WLMEIM_Toolbar_Item_ContextSwitch_Alert100"
            + "_spanicon")
    private WebElement watchListManagerViewButton;

    @FindBy(id = "EIM_AlertsSearch__EIM_SearchAlertCreatedBetween__FROM")
    private WebElement createdBetweenFromTextbox;

    @FindBy(id = "WLM_AlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM")
    private WebElement createdBetweenFromTextboxWLM;

    @FindBy(id = "EIM_AlertsSearch__ACTIVE_FLAG")
    private WebElement activeInactiveDropDown;

    @FindBy(id = "WLM_AlertsSearch__ACTIVE_FLAG")
    private WebElement activeInactiveDropDownWLM;

    @FindBy(id = "EIM_AlertsSearch__STATUS_ID")
    private WebElement statusDropDown;

    @FindBy(id = "WLM_AlertsSearch__STATUS_ID")
    private WebElement statusDropDownWLM;

    @FindBy(id = "WLM_AlertsSearch__AT_DATASOURCE_ID")
    private WebElement dataSourceDropDownWLM;

    @FindBy(xpath = sGenericTableXpath)
    private WebElement genericViewTable;

    @FindBy(xpath = sWlmTableXpath)
    private WebElement wlmViewTable;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_next")
    private WebElement nextPage;

    @FindBy(id = "NORDWLM_AlertsSearchResults_interactiveListTable_next")
    private WebElement wlmNextPage;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_processing")
    private WebElement genericProcessingField;

    @FindBy(id = "NORDWLM_AlertsSearchResults_interactiveListTable_processing")
    private WebElement wlmProcessingField;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert_35_spanicon")
    private WebElement linkToANewCaseButtonGeneric;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_MyAlert_LinkToExistingCase_27_spanicon")
    private WebElement linkToAnExistingCaseButtonGeneric;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_LinkAlertToCurrentCase_16_spanicon")
    private WebElement linkToTheCurrentCaseButtonGeneric;

    @FindBy(id = "EIM_AlertsSearchResultsEIM__AlertsList_AddNote_Popup1_spanicon")
    private WebElement addNoteButtonGeneric;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_MyAlert_Email_33_spanicon")
    private WebElement sendEmailButtonGeneric;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_AlertSearchNotify_62_spanicon")
    private WebElement sendNotificationButtonGeneric;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_CreateNewTask_34_spanicon")
    private WebElement createNewTaskButtonGeneric;

    @FindBy(id = "WLM_AlertsSearchResultsEIM_Nutto_MyAlertCreateNewCaseLinkAlert_350_spanicon")
    private WebElement linkToANewCaseButtonWlm;

    @FindBy(id = "WLM_AlertsSearchResultsEIM_MyAlert_LinkToExistingCase_270_spanicon")
    private WebElement linkToAnExistingCaseButtonWlm;

    @FindBy(id = "WLM_AlertsSearchResultsEIM_LinkAlertToCurrentCase_160_spanicon")
    private WebElement linkToTheCurrentCaseButtonWlm;

    @FindBy(id = "NORDWLM_AlertsSearchResultsEIM__AlertsList_AddNote_Popup10_spanicon")
    private WebElement addNoteButtonWlm;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_AlertSearchNotify_62_spanicon")
    private WebElement sendNotificationButtonWlm;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_MyAlert_Email_33_spanicon")
    private WebElement sendEmailButtonWlm;

    @FindBy(id = "EIM_AlertsSearchResultsEIM_CreateNewTask_34_spanicon")
    private WebElement createNewTaskButtonWlm;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1683_button50_spanicon")
    private WebElement myCasesButtonToolbar;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1684_button20_spanicon")
    private WebElement createNewCaseButtonToolbar;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1688_button60_spanicon")
    private WebElement myAlertsButtonToolbar;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1685_button70_spanicon")
    private WebElement myTasksButtonToolbar;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1690_button80_spanicon")
    private WebElement myNotificationsButtonToolbar;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_1686_button30_spanicon")
    private WebElement createNewAlertButtonToolbar;

    private static final String sGenericTableXpath = "//table[@id=\"EIM_AlertsSearchResults_interactiveListTable\"]"
            + "//tbody";

    private static final String sWlmTableXpath = "//table[@id=\"NORDWLM_AlertsSearchResults_interactiveListTable\"]//"
            + "tbody";

    public void clickSearch() {
        searchButton.click();
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void fillAllAlertsFields(AllAlerts allAlerts) {
        showPossibleViewsButton.click();
        genericViewButton.click();
        supplementaryAttributesLabel.click();
        selectElementByVisibleText(typeSubTypeDropDown, allAlerts.getTypeSubType());
        selectElementByVisibleText(alertSourceDropDown, allAlerts.getAlertSource());
        allAlerts.fillTextField(createdBetweenFromTextbox, allAlerts.getCreatedBetweenFrom());
        selectElementByVisibleText(activeInactiveDropDown, allAlerts.getActiveInactive());
        selectElementByVisibleText(statusDropDown, allAlerts.getStatus());
    }

    public void fillAllAlertsFieldsWLM(AllAlerts allAlerts) {
        getSupplementaryAttributesLabelWLM.click();
        selectElementByVisibleText(typeSubTypeDropDownWLM, allAlerts.getTypeSubType());
        selectElementByVisibleText(alertSourceDropDownWLM, allAlerts.getAlertSource());
        allAlerts.fillTextField(createdBetweenFromTextboxWLM, allAlerts.getCreatedBetweenFrom());
        selectElementByVisibleText(activeInactiveDropDownWLM, allAlerts.getActiveInactive());
        selectElementByVisibleText(statusDropDownWLM, allAlerts.getStatus());
        selectElementByVisibleText(dataSourceDropDownWLM, allAlerts.getDataSource());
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
                    genericViewButton.click();
                    break;
                case "Watch List Manager":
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

    private boolean checkIfElementIsPresentGenericView(String actionButtonName) {
        boolean isPresent = false;
        switch (actionButtonName) {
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

    private boolean checkIfElementIsPresentWlmView(String actionButtonName) {
        boolean isPresent = false;
        switch (actionButtonName) {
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

    private boolean checkIfElementIsPresentToolbar(String actionButtonName) {
        boolean isPresent = false;
        switch (actionButtonName) {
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
                    waits.waitForElementVisibility(genericProcessingField);
                    waits.waitForElementInvisibility(genericProcessingField);
                    break;
                case "View: Watch List Manager":
                    waits.waitForElementVisibility(wlmProcessingField);
                    waits.waitForElementInvisibility(wlmProcessingField);
                    break;
                default:
                    break;
            }
        } catch (Exception ignored) {
        }
    }

    private void findUnlockedAlert(String viewName) {
        String tableXpath = getTableXpathByView(viewName);
        WebElement alertsTable = getAlertsTableByView(viewName);
        List<WebElement> tableRowsList = alertsTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = alertsTable.findElements(By.xpath(tableXpath + "//tr")).size();
        boolean rowWithLockedAlertFound = true;
        while (rowWithLockedAlertFound) {
            for (WebElement tableRow : tableRowsList) {
                if (rowNum > maxRowNum) {
                    getNextPageButtonByView(viewName).click();
                    waits.waitForElementVisibility(getProcessingFieldByView(viewName));
                    waitForProcessingToFinish();
                    rowNum = 1;
                } else {
                    if (utils.isElementPresent(By.xpath("(" + tableXpath + "//td[2])[" + rowNum + "]/img"))) {
                        rowNum++;
                    } else {
                        WebElement alertLink = driver.findElement(By.xpath("(" + tableXpath + "//td[3])["
                                + rowNum + "]/a"));
                        alertLink.click();
                        rowWithLockedAlertFound = false;
                        break;
                    }
                }
            }
        }
    }

    private String getTableXpathByView(String viewName) {
        String xPath = "";
        switch (viewName) {
            case "View: Generic":
                xPath = sGenericTableXpath;
                break;
            case "View: Watch List Manager":
                xPath = sWlmTableXpath;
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
                alertsTable = genericViewTable;
                break;
            case "View: Watch List Manager":
                alertsTable = wlmViewTable;
                break;
            default:
                System.out.println("Available views: Generic, Watch List Manager");
                alertsTable = genericViewTable;
                break;
        }
        return alertsTable;
    }

    private WebElement getProcessingFieldByView(String viewName) {
        WebElement processingField;
        switch (viewName) {
            case "View: Generic":
                processingField = genericProcessingField;
                break;
            case "View: Watch List Manager":
                processingField = wlmProcessingField;
                break;
            default:
                System.out.println("Available views: Generic, Watch List Manager");
                processingField = genericProcessingField;
                break;
        }
        return processingField;
    }

    private WebElement getNextPageButtonByView(String viewName) {
        WebElement nextPageButton;
        switch (viewName) {
            case "View: Generic":
                nextPageButton = nextPage;
                break;
            case "View: Watch List Manager":
                nextPageButton = wlmNextPage;
                break;
            default:
                System.out.println("Available views: Generic, Watch List Manager");
                nextPageButton = nextPage;
                break;
        }
        return nextPageButton;
    }

    public void openUnlockedAlertFromAllAlertsScreen() {
        waitForProcessingToFinish();
        System.out.println("Opening all alerts on view\n" + getActualViewName());
        findUnlockedAlert(getActualViewName());
    }

    public void check2AlertsUnlockedNotAssignedToGivenAssigneeGenericView(String assigneeName) {
        if (utils.isElementPresent(genericProcessingField)) {
            waitForProcessingToFinish();
            findAlertUnlockedNotCheckedNotAssignedToGivenAssigneeGenericView(assigneeName);
            findAlertUnlockedNotCheckedNotAssignedToGivenAssigneeGenericView(assigneeName);
        }
    }

    public void check2AlertsUnlockedNotAssignedToGivenAssigneeWlmView(String assigneeName) {
        if (utils.isElementPresent(wlmProcessingField)) {
            waitForProcessingToFinish();
            findAlertUnlockedNotCheckedNotAssignedToGivenAssigneeWlmView(assigneeName);
            findAlertUnlockedNotCheckedNotAssignedToGivenAssigneeWlmView(assigneeName);
        }
    }

    public void checkAlertUnlockedNotAssignedToGivenAssigneeGenericView(String assigneeName) {
        if (utils.isElementPresent(genericProcessingField)) {
            waitForProcessingToFinish();
            findAlertUnlockedNotCheckedNotAssignedToGivenAssigneeGenericView(assigneeName);
        }
    }

    public void checkAlertUnlockedNotAssignedToGivenAssigneeWlmView(String assigneeName) {
        if (utils.isElementPresent(wlmProcessingField)) {
            waitForProcessingToFinish();
            findAlertUnlockedNotCheckedNotAssignedToGivenAssigneeWlmView(assigneeName);
        }
    }

    private void findAlertUnlockedNotCheckedNotAssignedToGivenAssigneeGenericView(String assigneeName) {
        List<WebElement> tableRowsList = genericViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = genericViewTable.findElements(By.xpath(sGenericTableXpath + "//tr")).size();
        boolean rowWithLockedAlertFound = true;
        WebElement checkBox = null;
        while (rowWithLockedAlertFound) {
            for (WebElement tableRow : tableRowsList) {
                if (rowNum > maxRowNum) {
                    nextPage.click();
                    waits.waitForElementVisibility(genericProcessingField);
                    waitForProcessingToFinish();
                    rowNum = 1;
                } else {
                    if (utils.isElementPresent(By.xpath("(" + sGenericTableXpath + "//td[2])[" + rowNum + "]/img"))
                            | driver.findElement(By.xpath("(" + sGenericTableXpath + "//td[7])[" + rowNum + "]"))
                            .getText().contains(assigneeName) | !driver.findElements(By
                            .xpath("//tr[" + rowNum + "][contains(@class,\"DTTT_selected selected\")]")).isEmpty()) {
                        rowNum++;
                    } else {
                        checkBox = driver.findElement(By.xpath("(" + sGenericTableXpath + "//td[1])["
                                + rowNum + "]"));
                        checkBox.click();
                        rowWithLockedAlertFound = false;
                        break;
                    }
                }
            }
        }
    }

    private void findAlertUnlockedNotCheckedNotAssignedToGivenAssigneeWlmView(String assigneeName) {
        List<WebElement> tableRowsList = wlmViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = wlmViewTable.findElements(By.xpath(sWlmTableXpath + "//tr")).size();
        boolean rowWithLockedAlertFound = true;
        while (rowWithLockedAlertFound) {
            for (WebElement tableRow : tableRowsList) {
                if (rowNum > maxRowNum) {
                    wlmNextPage.click();
                    waits.waitForElementVisibility(wlmProcessingField);
                    waitForProcessingToFinish();
                    rowNum = 1;
                } else {
                    if (utils.isElementPresent(By.xpath("(" + sWlmTableXpath + "//td[2])[" + rowNum + "]/img"))
                            | driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[7])[" + rowNum + "]"))
                            .getText().contains(assigneeName) | !driver.findElements(By
                            .xpath("//tr[" + rowNum + "][contains(@class,\"DTTT_selected selected\")]")).isEmpty()) {
                        rowNum++;
                    } else {
                        WebElement checkBox = driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[1])["
                                + rowNum + "]"));
                        checkBox.click();
                        rowWithLockedAlertFound = false;
                        break;
                    }
                }
            }
        }
    }

    private List<WebElement> listOfCheckedRows() {
        return driver.findElements(By.xpath("//tr[contains(@class,\"DTTT_selected selected\")]"));
    }

    public void massAssignClick(String actionLinkName) {
        WebElement action = driver.findElement(By.linkText(actionLinkName));
        waits.waitForElementToBeClickable(action);
        action.click();
    }

    public void saveCheckedAlertsId() {
        String checkedAlertRow1 = listOfCheckedRows().get(0).getText();
        String checkedAlertRow2 = listOfCheckedRows().get(1).getText();
        String[] parts1 = checkedAlertRow1.split(" ");
        String checkedAlertId1 = parts1[0];
        String[] parts2 = checkedAlertRow2.split(" ");
        String checkedAlertId2 = parts2[0];
        scenarioDataContainer.putValue("checkedAlertId1", checkedAlertId1);
        scenarioDataContainer.putValue("checkedAlertId2", checkedAlertId2);
    }

    private String getAssignedAlertsId1() {
        return scenarioDataContainer.getValue("checkedAlertId1");
    }

    private String getAssignedAlertsId2() {
        return scenarioDataContainer.getValue("checkedAlertId2");
    }

    public String getAssignedAlert1AssigneeGenericView() {
        List<WebElement> tableRowsList = genericViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = genericViewTable.findElements(By.xpath(sGenericTableXpath + "//tr")).size();
        String assignedTo = null;
        for (WebElement tableRow : tableRowsList) {
            if (rowNum > maxRowNum) {
                nextPage.click();
                waits.waitForElementVisibility(genericProcessingField);
                waitForProcessingToFinish();
                rowNum = 1;
            } else {
                if (!driver.findElement(By.xpath("(" + sGenericTableXpath + "//td[3]/a)[" + rowNum + "]"))
                        .getText().equals(getAssignedAlertsId1())) {
                    rowNum++;
                } else {
                    assignedTo = driver.findElement(By.xpath("(" + sGenericTableXpath + "//td[7])["
                            + rowNum + "]")).getText();
                    break;
                }
            }
        }
        return assignedTo;
    }

    public String getAssignedAlert1AssigneeWlmView() {
        List<WebElement> tableRowsList = wlmViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = wlmViewTable.findElements(By.xpath(sWlmTableXpath + "//tr")).size();
        String assignedTo = null;
        for (WebElement tableRow : tableRowsList) {
            if (rowNum > maxRowNum) {
                wlmNextPage.click();
                waits.waitForElementVisibility(wlmProcessingField);
                waitForProcessingToFinish();
                rowNum = 1;
            } else {
                if (!driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[3]/a)[" + rowNum + "]"))
                        .getText().equals(getAssignedAlertsId1())) {
                    rowNum++;
                } else {
                    assignedTo = driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[7])["
                            + rowNum + "]")).getText();
                    break;
                }
            }
        }
        return assignedTo;
    }

    public String getAssignedAlert1StatusGenericView() {
        List<WebElement> tableRowsList = genericViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = genericViewTable.findElements(By.xpath(sGenericTableXpath + "//tr")).size();
        String status = null;
        for (WebElement tableRow : tableRowsList) {
            if (rowNum > maxRowNum) {
                nextPage.click();
                waits.waitForElementVisibility(genericProcessingField);
                waitForProcessingToFinish();
                rowNum = 1;
            } else {
                if (!driver.findElement(By.xpath("(" + sGenericTableXpath + "//td[3]/a)[" + rowNum + "]"))
                        .getText().equals(getAssignedAlertsId1())) {
                    rowNum++;
                } else {
                    status = driver.findElement(By.xpath("(" + sGenericTableXpath + "//td[12])["
                            + rowNum + "]")).getText();
                    break;
                }
            }
        }
        return status;
    }

    public String getAssignedAlert1StatusWlmView() {
        List<WebElement> tableRowsList = wlmViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = wlmViewTable.findElements(By.xpath(sWlmTableXpath + "//tr")).size();
        String status = null;
        for (WebElement tableRow : tableRowsList) {
            if (rowNum > maxRowNum) {
                wlmNextPage.click();
                waits.waitForElementVisibility(wlmProcessingField);
                waitForProcessingToFinish();
                rowNum = 1;
            } else {
                if (!driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[3]/a)[" + rowNum + "]"))
                        .getText().equals(getAssignedAlertsId1())) {
                    rowNum++;
                } else {
                    status = driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[10])["
                            + rowNum + "]")).getText();
                    break;
                }
            }
        }
        return status;
    }

    public String getAssignedAlert2AssigneeGenericView() {
        List<WebElement> tableRowsList = genericViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = genericViewTable.findElements(By.xpath(sGenericTableXpath + "//tr")).size();
        String assignedTo = null;
        for (WebElement tableRow : tableRowsList) {
            if (rowNum > maxRowNum) {
                nextPage.click();
                waits.waitForElementVisibility(genericProcessingField);
                waitForProcessingToFinish();
                rowNum = 1;
            } else {
                if (!driver.findElement(By.xpath("(" + sGenericTableXpath + "//td[3]/a)[" + rowNum + "]"))
                        .getText().equals(getAssignedAlertsId2())) {
                    rowNum++;
                } else {
                    assignedTo = driver.findElement(By.xpath("(" + sGenericTableXpath + "//td[7])["
                            + rowNum + "]")).getText();
                    break;
                }
            }
        }
        return assignedTo;
    }

    public String getAssignedAlert2AssigneeWlmView() {
        List<WebElement> tableRowsList = wlmViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = wlmViewTable.findElements(By.xpath(sWlmTableXpath + "//tr")).size();
        String assignedTo = null;
        for (WebElement tableRow : tableRowsList) {
            if (rowNum > maxRowNum) {
                wlmNextPage.click();
                waits.waitForElementVisibility(wlmProcessingField);
                waitForProcessingToFinish();
                rowNum = 1;
            } else {
                if (!driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[3]/a)[" + rowNum + "]"))
                        .getText().equals(getAssignedAlertsId2())) {
                    rowNum++;
                } else {
                    assignedTo = driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[7])["
                            + rowNum + "]")).getText();
                    break;
                }
            }
        }
        return assignedTo;
    }

    public String getAssignedAlert2StatusGenericView() {
        List<WebElement> tableRowsList = genericViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = genericViewTable.findElements(By.xpath(sGenericTableXpath + "//tr")).size();
        String status = null;
        for (WebElement tableRow : tableRowsList) {
            if (rowNum > maxRowNum) {
                nextPage.click();
                waits.waitForElementVisibility(genericProcessingField);
                waitForProcessingToFinish();
                rowNum = 1;
            } else {
                if (!driver.findElement(By.xpath("(" + sGenericTableXpath + "//td[3]/a)[" + rowNum + "]"))
                        .getText().equals(getAssignedAlertsId2())) {
                    rowNum++;
                } else {
                    status = driver.findElement(By.xpath("(" + sGenericTableXpath + "//td[12])["
                            + rowNum + "]")).getText();
                    break;
                }
            }
        }
        return status;
    }

    public String getAssignedAlert2StatusWlmView() {
        List<WebElement> tableRowsList = wlmViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = wlmViewTable.findElements(By.xpath(sWlmTableXpath + "//tr")).size();
        String status = null;
        for (WebElement tableRow : tableRowsList) {
            if (rowNum > maxRowNum) {
                wlmNextPage.click();
                waits.waitForElementVisibility(wlmProcessingField);
                waitForProcessingToFinish();
                rowNum = 1;
            } else {
                if (!driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[3]/a)[" + rowNum + "]"))
                        .getText().equals(getAssignedAlertsId2())) {
                    rowNum++;
                } else {
                    status = driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[10])["
                            + rowNum + "]")).getText();
                    break;
                }
            }
        }
        return status;
    }

    private void findUnlockedAlertWithAssignToMeGeneric() {
        List<WebElement> tableRowsList = genericViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = genericViewTable.findElements(By.xpath(sGenericTableXpath + "//tr")).size();
        boolean rowWithLockedAlertFound = true;
        while (rowWithLockedAlertFound) {
            for (WebElement tableRow : tableRowsList) {
                if (rowNum > maxRowNum) {
                    nextPage.click();
                    waits.waitForElementVisibility(genericProcessingField);
                    waitForProcessingToFinish();
                    rowNum = 1;
                } else {
                    if (utils.isElementPresent(By.xpath("(" + sGenericTableXpath + "//td[2])[" + rowNum + "]/img"))
                            | !utils.isElementPresent(By.xpath("(" + sGenericTableXpath + "//td[7])[" + rowNum
                            + "]/a"))) {
                        rowNum++;
                    } else {
                        WebElement assignToMeLink = driver.findElement(By.xpath("(" + sGenericTableXpath
                                + "//td[7])[" + rowNum + "]/a"));
                        assignToMeLink.click();
                        rowWithLockedAlertFound = false;
                        break;
                    }
                }
            }
        }
    }

    private void findUnlockedAlertWithAssignToMeWlm() {
        List<WebElement> tableRowsList = wlmViewTable.findElements(By.tagName("tr"));
        int rowNum = 1;
        int wlmMaxRowNum = wlmViewTable.findElements(By.xpath(sWlmTableXpath + "//tr")).size();
        boolean rowWithLockedAlertFound = true;
        while (rowWithLockedAlertFound) {
            for (WebElement tableRow : tableRowsList) {
                if (rowNum > wlmMaxRowNum) {
                    wlmNextPage.click();
                    waits.waitForElementVisibility(wlmProcessingField);
                    waitForProcessingToFinish();
                    rowNum = 1;
                } else {
                    if (utils.isElementPresent(By.xpath("(" + sWlmTableXpath + "//td[2])[" + rowNum + "]/img"))
                            | !utils.isElementPresent(By.xpath("(" + sWlmTableXpath + "//td[7])[" + rowNum + "]/a"))) {
                        rowNum++;
                    } else {
                        WebElement assignToMeLink = driver.findElement(By.xpath("(" + sWlmTableXpath + "//td[7])["
                                + rowNum + "]/a"));
                        assignToMeLink.click();
                        rowWithLockedAlertFound = false;
                        break;
                    }
                }
            }
        }
    }

    public void assignAnAlertToMe() {
        switch (getActualViewName()) {
            case "View: Generic":
                if (utils.isElementPresent(genericProcessingField)) {
                    waitForProcessingToFinish();
                    findUnlockedAlertWithAssignToMeGeneric();
                }
                break;
            case "View: Watch List Manager":
                if (utils.isElementPresent(wlmProcessingField)) {
                    waitForProcessingToFinish();
                    findUnlockedAlertWithAssignToMeWlm();
                }
                break;
            default:
                break;
        }
    }

    private int numberOfAlertsWithGivenStatus(String status) {
        List<WebElement> listOfAlerts = driver.findElements(By
                .xpath("//td[contains(text(),\"" + status + "\")]"));
        boolean noAlertsFound = true;
        while (noAlertsFound) {
            if (listOfAlerts.isEmpty()) {
                if (!utils.isElementPresent(By.xpath("//a[@class='fg-button ui-button ui-state-default "
                        + "next ui-state-disabled']"))) {
                    nextPage.click();
                    waitForProcessingToFinish();
                } else {
                    break;
                }
            } else {
                noAlertsFound = false;
            }
        }
        return driver.findElements(By.xpath("//td[contains(text(),\"" + status + "\")]")).size();
    }

    public int getNumberOfAlertsWithGivenStatus(String viewName, String status) {
        int numberOfAlerts = 0;
        switch (viewName) {
            case "Generic":
                waits.waitForElementVisibility(genericViewTable);
                numberOfAlerts = numberOfAlertsWithGivenStatus(status);
                break;
            case "Watch List Manager":
                waits.waitForElementVisibility(wlmViewTable);
                numberOfAlerts = numberOfAlertsWithGivenStatus(status);
                break;
            default:
                break;
        }
        return numberOfAlerts;
    }
}