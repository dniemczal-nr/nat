package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.AlertDetails;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.remote.LocalFileDetector;
import org.openqa.selenium.remote.RemoteWebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;
import java.util.*;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;

public class AlertDetailsPage extends CommonNetRevealPage<AlertDetailsPage> {
    public static AlertDetailsPage initAlertDetailsPage() {
        return new AlertDetailsPage().get();
    }

    private static final String sAssignAlertString = "AML__uAssignAlert_spanicon";
    @FindBy(id = sAssignAlertString)
    private WebElement assignAlert;

    private static final String sAssignAlertToMe = "EIM__uAlertAssignToMe_spanicon";
    @FindBy(id = sAssignAlertToMe)
    private WebElement assignAlertToMe;

    @FindBy(id = "EIM_searchEIMUser__EIM_searchEIMUser_userName")
    private WebElement userSearch;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement searchButton;

    @FindBy(id = "EIM_MatchingUserResults_listTable")
    private WebElement resultsTable;

    @FindBy(id = "EIM_ReasonAndCommentEdit__EIM_Comment")
    private WebElement commentField;

    @FindBy(xpath = "//span[contains(@id, 'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__Status_RO_v32 ')]")
    private WebElement alertStatus;

    @FindBy(id = "AML__SMAlertManagement_v32tab")
    private WebElement managementTab;

    private static final String sFrontOfficeSolicitationString = "AML__uAskFrontOffice(Assigned)_spanicon";
    @FindBy(id = sFrontOfficeSolicitationString)
    private WebElement frontOfficeSolicitation;

    @FindBy(xpath = "//span[input[@name='ASSIGNED_TO']]")
    private WebElement assignedTo;

    @FindBy(xpath = "//span[input[@name='LAST_UPDATED_BY']]")
    private WebElement updatedBy;

    @FindBy(xpath = "//span[input[@name='ASSIGNED_BY']]")
    private WebElement assignedBy;

    @FindBy(xpath = "//td[@class='cell_EIM_AlertUserNameResults']/a")
    private WebElement firstUserResult;

    @FindBy(xpath = "//a[contains(@id, 'PeopleAndDates')]")
    private WebElement peopleAndDates;

    @FindBy(xpath = "//label[@for='AML__ManualAlertDetails_v32__AML__AlertIdentifier_RO_v32']"
            + "/parent::span/following-sibling::span")
    private WebElement id;

    @FindBy(id = "AML__uCloseAlertwithSC(Assigned)_spanicon")
    private WebElement closeWithClarificationButton;

    @FindBy(id = "AML__uCloseAlertNonSusp(Triage)_v32_spanicon")
    private WebElement closeAlertNonSuspButton;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Entities30_dd_icon")
    private WebElement entitiesDropdown;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Subjects20_dd_icon")
    private WebElement subjectsDropdown;

    @FindBy(id = "EIM_AssembleViewAlertInformationEIM_AlertDetailsAssembleViewCaseInformation_Content40_dd_icon")
    private WebElement contentDropdown;

    @FindBy(id = "AML__ManualAlertDetails_v32__AML__AlertDescription_Edit_v32")
    private WebElement description;

    @FindBy(id = "AML__ManualAlertDetails_v32__AL_DOM_REP_REASON_CODE_PARENT")
    private WebElement alertCategory;

    @FindBy(id = "AML__ManualAlertDetails_v32__AML__DueDate_Edit_v32")
    private WebElement dueDate;

    @FindBy(id = "AML__ManualAlertDetails_v32__ORGUNIT_ID")
    private WebElement orgUnit;

    @FindBy(id = "AML__ManualAlertDetails_v32__AL_DOM_REP_REASON_CODE")
    private WebElement subCategory;

    @FindBy(id = "AML__ManualAlertDetails_v32__AML__AlertReportedBy_Edit_v32")
    private WebElement reportedBy;

    @FindBy(id = "INS_SMAlertCustomerPolicies_v46tab")
    private WebElement customerPoliciesTab;

    private static final String sFirstActionString = "//div[@id='outerSectionEIM_AlertKeyAction']"
            + "//div[contains(concat(' ',normalize-space(@class),' '),' collapsibleButtons ')]/a[1]";
    @FindBy(xpath = sFirstActionString)
    private WebElement firstAction;

    @FindBy(id = "INS_AlertSubjectDetailsINS_AlertSubjectOperations5_spanicon")
    private WebElement operationsButton;

    @FindBy(xpath = "(//tr[@role = 'row' and (contains(@class, 'odd'))])[1]")
    private WebElement firstRowOfAlertScoreTable;

    @FindBy(xpath = "//table[@id = 'INS_SMAlertCustomerPolicies_v46_listTable']/tbody/descendant::tr"
            + "[contains(@id, 'INS_SMAlertCustomerPolicies')]")
    private WebElement firstRowOfCustomerPoliciesTable;

    @FindBy(xpath = "//tr/td[normalize-space(@class) = 'DATASOURCE_RECORD_REF_ID']/a")
    private WebElement operationIdColumnHyperlink;

    @FindBy(xpath = "//tr/td[normalize-space(@class) = 'POLICY_SOURCE_REF_ID']/a")
    private WebElement policyIdColumnHyperlink;

    @FindBy(xpath = "//tr/td[normalize-space(@class) = 'POLICY_HOLDER_NAME']")
    private WebElement policyNameColumn;

    @FindBy(xpath = "//tr/td[normalize-space(@class) = 'PROFILE_VIEWER']")
    private WebElement policyViewerColumn;

    @FindBy(xpath = "//label[text() = 'Subject ID']/ancestor::td/span[contains(@class, 'pairRight')]/a")
    private WebElement subjectIdHyperlink;

    @FindBy(xpath = "//a[contains(@id, 'Action')]")
    private WebElement keyActionsTab;

    @FindBy(xpath = "//img[@alt = 'Alert Audit Log']")
    private WebElement auditButton;

    @FindBy(xpath = "//span[contains(@class, 'AssignedTo')]/span")
    private WebElement assignedToValue;

    @FindBy(xpath = "//form[contains(@name, 'Actions')]/div/div/a")
    private WebElement keyActionsButtonsSections;

    @FindBy(xpath = "//span[contains(text(), 'Alert Details')]")
    private WebElement alertDetails;

    @FindBy(xpath = "//a[contains(text(), 'Alert Management')]")
    private WebElement alertManagementTab;

    @FindBy(xpath = "//span[contains(@id,'AlertAttachFile')]/img")
    private WebElement attachFileButton;

    @FindBy(xpath = "//span[contains(@id,'Alert_AddNote')]/img")
    private WebElement addNoteButton;

    @FindBy(xpath = "//textarea[contains(@id,'Alert_AddNote')]")
    private WebElement addNoteTextarea;

    @FindBy(xpath = "//input[contains(@name,'DOCUMENT_NAME')]")
    private WebElement documentNameField;

    @FindBy(xpath = "//input[contains(@id,'AlertFileURL')]")
    private WebElement chooseFileButton;

    @FindBy(xpath = "//a[contains(@id, 'Send_email')]/img")
    private WebElement sendEmailButton;

    @FindBy(xpath = "//input[contains(@id, 'EmailToUser')]")
    private WebElement emailToUser;

    @FindBy(xpath = "//textarea[contains(@id, 'MessageBody')]")
    private WebElement emailMessageBody;

    @FindBy(xpath = "//a[contains(@id, 'SendMail')]/span")
    private WebElement sendEmailToUserButton;

    public String getUpdatedByValue() {
        return updatedBy.getText();
    }

    public String getAssignedToValue() {
        return assignedTo.getText();
    }

    public String getAssignedByValue() {
        return assignedBy.getText();
    }


    public void selectAlertAction(String action) {
        switch (action) {
            case "Nouvelle alerte":
                assignAlertToUser("admin");
                break;
            case "Assigner à moi-même":
                assignAlertToMe();
                break;
            case "Clôturer avec clarification satisfaisante":
                closeAlertForSpecificAction(closeWithClarificationButton);
                break;
            case "Clôturer dans l’absence d’indice LCB":
                closeAlertForSpecificAction(closeAlertNonSuspButton);
                break;
            default:
                System.out.println("Action not found");
                break;
        }
    }

    public void selectAlertAction(String action, AlertDetails alertDetails) {
        switch (action) {
            case "Solliciter Front Office":
                assignToFrontOfficeSolicitation(alertDetails);
                break;
            default:
                System.out.println("Action not found");
                break;
        }
    }

    private void assignAlertToMe() {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver).pause(3000)
                .moveToElement(driver.findElement(By.xpath(sFirstActionString)))
                .pause(3000)
                .moveToElement(driver.findElement(By.id(sAssignAlertToMe)))
                .click(driver.findElement(By.id(sAssignAlertToMe)))
                .build()
                .perform();
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("Automatic Test " + Calendar.getInstance().getTime());
        saveButton.click();
    }

    private void assignAlertToUser(String username) {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver).pause(3000)
                .moveToElement(driver.findElement(By.xpath(sFirstActionString)))
                .pause(3000)
                .moveToElement(driver.findElement(By.id(sAssignAlertString)))
                .click(driver.findElement(By.id(sAssignAlertString)))
                .build()
                .perform();
        waits.waitForElementVisibility(userSearch);
        userSearch.sendKeys("a%");
        searchButton.click();
        waits.waitForElementVisibility(resultsTable);
        driver.findElement(By.xpath("//a[contains(text(),\"" + username + "\")]")).click();
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("Automatic Test " + Calendar.getInstance().getTime());
        saveButton.click();
    }

    private void assignToFrontOfficeSolicitation(AlertDetails alertDetails) {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver).pause(3000)
                .moveToElement(driver.findElement(By.xpath(sFirstActionString)))
                .pause(3000)
                .moveToElement(driver.findElement(By.id(sFrontOfficeSolicitationString)))
                .click(driver.findElement(By.id(sFrontOfficeSolicitationString)))
                .build()
                .perform();
        waits.waitForElementVisibility(userSearch);
        if (!alertDetails.getAssignedTo().equals("Supervisor CH")) {
            userSearch.sendKeys("S%");
        } else {
            userSearch.sendKeys("A%");
        }
        searchButton.click();
        waits.waitForElementVisibility(resultsTable);
        firstUserResult.click();
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("Automatic Test " + Calendar.getInstance().getTime());
        saveButton.click();
    }

    public String getAlertStatus() {
        return alertStatus.getText();
    }

    public String getAssignedTo() {
        if (!assignedTo.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(peopleAndDates);
            waits.waitForElementVisibility(assignedTo);
        }
        return assignedTo.getText();
    }

    public void selectManagementOfTheAlertTab() {
        if (utils.isElementPresent(managementTab)) {
            waits.waitForElementToBeClickableAndClick(managementTab);
        }
    }

    public void openPeoplesAndDates() {
        if (!assignedTo.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(peopleAndDates);
            waits.waitForElementVisibility(assignedTo);
        }
    }

    private void closeAlertForSpecificAction(WebElement element) {
        waits.waitForElementToBeClickable(firstAction);
        new Actions(driver).pause(3000)
                .moveToElement(driver.findElement(By.xpath(sFirstActionString)))
                .pause(3000)
                .moveToElement(element)
                .click(element)
                .build()
                .perform();
        waits.waitForElementVisibility(commentField);
        commentField.sendKeys("Automatic Test " + Calendar.getInstance().getTime());
        saveButton.click();
    }

    public boolean isButtonDisplayed(String buttonName) {
        String path = "//span[text()=\"" + buttonName + "\"]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean checkIfDropdownContainsOption(List<Map<String, String>> mapList) {
        boolean result = false;
        try {
            for (Map<String, String> aList : mapList) {
                String dropdownName = aList.get("dropdown name");
                String dropdownOption = aList.get("dropdown option");
                if (dropdownOption != null) {
                    switch (dropdownName) {
                        case "Create New Case":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropdownOption + "' and contains(@id, 'CreateCase')]"));
                            break;
                        case "Create New Alert":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropdownOption + "' and contains(@id, 'CreateAlert')]"));
                            break;
                        case "Subjects":
                            result = utils.isElementPresent(By.xpath("//span[text() = "
                                    + "'Subjects']/ancestor::li/descendant::span[text() = '" + dropdownOption + "']"));
                            break;
                        case "Entities":
                            result = utils.isElementPresent(By.xpath("//span[text() = "
                                    + "'Entities']/ancestor::li/descendant::span[text() = '" + dropdownOption + "']"));
                            break;
                        case "Type/Sub-Type":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropdownOption
                                            + "' and contains(@id, 'INS_AlertsSearch__DOMAIN_ID')]"));
                            break;
                        case "Link alert(s) to a new case":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropdownOption
                                            + "' and contains(@id, 'INS_AlertsSearchResultsINS')]"));
                            break;
                        case "Organization Unit":
                            result = utils.isElementPresent(By.xpath(
                                    "//span[text() = '" + dropdownOption
                                            + "' and contains(@id, 'INS_AlertsSearch__ORGUNIT_ID')]"));
                            break;
                        default:
                            result = false;
                            break;
                    }
                }
            }
        } catch (Exception e) {
            throw new NoSuchElementException();
        }
        return result;
    }

    public WebElement hoverOverDropdown(String dropdownName) {
        WebElement dropdown;
        switch (dropdownName) {
            case "Personnes":
                dropdown = subjectsDropdown;
                break;
            case "Entités":
                dropdown = entitiesDropdown;
                break;
            case "Contenu":
                dropdown = contentDropdown;
                break;
            default:
                throw new NoSuchElementException("Incorrect dropdown name. Please try French name of dropdown.");
        }
        new Actions(driver)
                .moveToElement(dropdown)
                .pause(1000)
                .build().perform();
        return dropdown;
    }

    public void selectElementFromDropdown(WebElement dropdown, String value) {
        dropdown.findElement(By.xpath(".//a[@title=\"" + value + "\"]/span")).click();
    }

    public void saveAlertId() {
        waits.waitForElementVisibility(id);
        scenarioDataContainer.putValue(alertId, id.getText());
    }

    public boolean isAccessToAlertActionsForbidden() {
        String actionButtons = "//form[@name=\"EIM_AlertKeyActionForm\"]"
                + "//div[@class=\"collapsibleButtons full\"]/a";
        String disabledActions = "//div[@class=\"collapsibleButtons full\"]"
                + "/a[@class=\"disabledButton textbutton left\"]";
        return driver.findElements(By.xpath(actionButtons)).size()
                == driver.findElements(By.xpath(disabledActions)).size();
    }

    public boolean isAccessToAlertModificationForbidden() {
        List<WebElement> list = Arrays.asList(description, alertCategory, dueDate, orgUnit, subCategory, reportedBy);
        for (WebElement element : list) {
            if (element.isEnabled()) {
                return false;
            }
        }
        return true;
    }

    public void clickOnOperationsButton() {
        waits.waitForElementToBeClickableAndClick(operationsButton);
    }

    public void clickOnFirstOperationIdLink() {
        waits.waitForElementVisibility(firstRowOfAlertScoreTable);
        int i = 1;
        String path = "(//td[contains(concat(' ',normalize-space(@class),' '),'DATASOURCE_RECORD_REF_ID')]/a)"
                + "[" + i + "]";
        while (driver.findElement(By.xpath(path)).getText().equals("")) {
            i++;
            path = "(//td[contains(concat(' ',normalize-space(@class),' '),'DATASOURCE_RECORD_REF_ID')]/a)"
                    + "[" + i + "]";
        }
        driver.findElement(By.xpath(path)).click();
    }

    public void clickOnCustomerPoliciesTab() {
        waits.waitForElementToBeClickableAndClick(customerPoliciesTab);
    }

    public void clickOnFirstPolicyIdLink() {
        waits.waitForElementVisibility(firstRowOfAlertScoreTable);
        driver.findElement(By.xpath(
                "(//td[contains(concat(' ',normalize-space(@class),' '),'cell_INS_AlertPolicySrcID')]/a)[1]")).click();
    }

    public boolean areTabsPresent(List<String> listOfFields) {
        boolean result = false;
        for (String element : listOfFields) {
            result = utils.isElementPresent(By.xpath("//a[text() = '" + element + "']"));
            if (!result) {
                return false;
            }
        }
        return result;
    }

    public boolean isColumnPresent(String columnName) {
        switch (columnName) {
            case "Operation ID":
                return utils.isElementPresent(operationIdColumnHyperlink);
            case "Policy ID":
                return utils.isElementPresent(policyIdColumnHyperlink);
            case "Policy Name":
                return utils.isElementPresent(policyNameColumn);
            case "Policy Viewer":
                return utils.isElementPresent(policyViewerColumn);
            default:
                return false;
        }
    }

    public boolean isOperationButtonPresent() {
        return utils.isElementPresent(operationsButton);
    }

    public boolean checkIfFieldSubjectIdHasHyperlinkAsValue() {
        return utils.isElementPresent(subjectIdHyperlink);
    }

    public void clickSubjectIdHyperlink() {
        waits.waitForElementToBeClickableAndClick(subjectIdHyperlink);
    }

    public void hoverMouseOverAvailableKeyActionsArea() {
        By xpath = By.xpath("//div[contains(@id, 'AlertKeyAction')]//div[@class = 'collapsibleButtonsOuter']");

        WebElement element = driver.findElement(xpath);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
    }

    public void clickKeyActionButton(String buttonName) {
        String actionButtonsXpath = "//span[text() = '" + buttonName + "']";
        waits.waitForElementToBeClickableAndClick(By.xpath(actionButtonsXpath));
    }

    public String getStatusOfAlert() {
        waits.waitForElementVisibility(keyActionsTab);
        String[] splitSectionName = keyActionsTab.getText().split(": ");
        return splitSectionName[0];
    }

    public void clickAuditButton() {
        waits.waitForElementToBeClickableAndClick(auditButton);
    }

    public void clickSelectedButton(String buttonName) {
        String xpath = "//span[contains(text(), '" + buttonName + "')]";
        WebElement button = driver.findElement(By.xpath(xpath));
        waits.waitForElementToBeClickableAndClick(button);
    }

    public void goToTab(String tabName) {
        By xpath = By.xpath("//a[text() = '" + tabName + "']");
        waits.waitForElementToBeClickableAndClick(driver.findElement(xpath));
    }

    public String getAssignedUsername() {
        waits.waitForElementVisibility(assignedToValue);
        return assignedToValue.getText();
    }

    public void saveAlertIdValue() {
        scenarioDataContainer.putValue(alertId, getAlertIdFromHeader());
    }

    private String getAlertIdFromHeader() {
        waits.waitForElementVisibility(getHeader());
        String[] splittedHeader = getHeader().getText().split(": ");
        String lastPartOfSplittedHeader = splittedHeader[splittedHeader.length - 1];
        String alertId;
        if (lastPartOfSplittedHeader.contains("-")) {
            String[] alertIdWithName = lastPartOfSplittedHeader.split(" -");
            alertId = alertIdWithName[0];
        } else {
            alertId = lastPartOfSplittedHeader;
        }
        return alertId;
    }

    public boolean isKeyActionButtonsPresent() {
        return utils.isElementPresent(keyActionsButtonsSections);
    }

    public void clickAlertDetailsButton() {
        waits.waitForElementToBeClickableAndClick(alertDetails);
    }

    public void clickOnAlertManagementTab() {
        waits.waitForElementToBeClickableAndClick(alertManagementTab);
    }

    public void expandPeopleAndDatesSection() {
        waits.waitForElementToBeClickableAndClick(peopleAndDates);
    }

    public List<String> getListOfKeyActions() {
        By xpath = By.xpath("//div[contains(@id, 'AlertKeyAction')]//a/span");
        List<WebElement> webElements = driver.findElements(xpath);
        List<String> listOfKeyActions = new ArrayList<>();
        webElements.forEach(webElement -> listOfKeyActions.add(webElement.getText()));
        Collections.sort(listOfKeyActions);
        return listOfKeyActions;
    }

    public void navigateToTab(String tabName) {
        if (tabName.equals("Task") || tabName.equals("Tasks")) {
            tabName = "Work10";
        } else if (tabName.equals("Alert Details")) {
            tabName = "Summary";
        }
        String path = "//a[contains(@id,'AssembleViewAlertInformation')]/span[contains(@id,'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void navigateToSpecifiedTabInContentTab(String tabName) {
        String path = "//a[contains(@id,'AlertContent')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickAttachFileButton() {
        waits.waitForElementToBeClickableAndClick(attachFileButton);
    }

    public void fillRequiredToAttachFileFields() {
        waits.waitForElementVisibility(documentNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        documentNameField.sendKeys(uniqueText);
        File file = new File("TestFiles/attachments/beast.jpg");
        String absolutePath = file.getAbsolutePath();
        WebElement addFile = driver.findElement(By.xpath("//input[contains(@id,'AlertFileURL')]"));
        ((RemoteWebElement) addFile).setFileDetector(new LocalFileDetector());
        addFile.sendKeys(absolutePath);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickAddNotesButton() {
        waits.waitForElementToBeClickableAndClick(addNoteButton);
    }

    public void fillRequiredToAddNotesFields(String note) {
        waits.waitForElementVisibility(addNoteTextarea);
        addNoteTextarea.sendKeys(note);
    }

    public void clickSendEmailButton() {
        waits.waitForElementToBeClickableAndClick(sendEmailButton);
    }

    public void fillRequiredToSendEmailFieldsAndSend() {
        waits.waitForElementVisibility(emailToUser);
        emailToUser.sendKeys("test@axagctesttest.com");
        waits.waitForElementVisibility(emailMessageBody);
        emailMessageBody.sendKeys("AT-1589");
        waits.waitForElementToBeClickableAndClick(sendEmailToUserButton);
    }
}