package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AlertDetails;
import com.netreveal.support.ExceptionHelper;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.WlmListRecord;
import com.netreveal.support.mapOfValues.AlertDetails.MapOfAssembleAndView;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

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

    @FindBy(id = "AML__ManualAlertDetails_v32AML__AlertUpdateSave_v321_spanicon")
    private WebElement saveButton;

    @FindBy(xpath = "//span[@class=\"pairRight fieldspan_AML__Status_RO_v32 \"]")
    private WebElement alertStatus;

    @FindBy(id = "WLM_BatchAlertDetails_Section_EimInt_v47tab")
    private WebElement managementTab;

    private static final String sFrontOfficeSolicitationString = "AML__uAskFrontOffice(Assigned)_spanicon";
    @FindBy(id = sFrontOfficeSolicitationString)
    private WebElement frontOfficeSolicitation;

    @FindBy(xpath = "//td[span[contains(.,\'Assigned To\')]]//span[contains(@class,\'pairRight\')]")
    private WebElement assignedTo;

    @FindBy(xpath = "//td[span[contains(.,\'PEP\')]]//span[contains(@class,\'pairRight\')]")
    private WebElement isPepList;

    @FindBy(xpath = "//td[@class=\'cell_EIM_AlertUserNameResults\']/a")
    private WebElement firstUserResult;

    @FindBy(id = "AML__PeopleAndDates_RO_v32")
    private WebElement peopleAndDates;

    @FindBy(xpath = "//label[@for=\"AML__ManualAlertDetails_v32__AML__AlertIdentifier_RO_v32\"]"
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

    private static final String sFirstActionString = "//div[@id=\"outerSectionEIM_AlertKeyAction\"]"
            + "//div[contains(concat(' ',normalize-space(@class),' '),' collapsibleButtons ')]/a[1]";
    @FindBy(xpath = sFirstActionString)
    private WebElement firstAction;

    @FindBy(id = "INS_AlertSubjectDetailsINS_AlertSubjectOperations5_spanicon")
    private WebElement operationsButton;

    @FindBy(xpath = "(//tr[@role = \'row\' and (contains(@class, \'odd\'))])[1]")
    private WebElement firstRowOfAlertScoreTable;

    @FindBy(xpath = "//table[@id = \'INS_SMAlertCustomerPolicies_v46_listTable\']/tbody/descendant::tr"
            + "[contains(@id, \'INS_SMAlertCustomerPolicies\')]")
    private WebElement firstRowOfCustomerPoliciesTable;

    @FindBy(xpath = "//tr/td[normalize-space(@class) = \'DATASOURCE_RECORD_REF_ID\']/a")
    private WebElement operationIdColumnHyperlink;

    @FindBy(xpath = "//tr/td[normalize-space(@class) = \'POLICY_SOURCE_REF_ID\']/a")
    private WebElement policyIdColumnHyperlink;

    @FindBy(xpath = "//tr/td[normalize-space(@class) = \'POLICY_HOLDER_NAME\']")
    private WebElement policyNameColumn;

    @FindBy(xpath = "//tr/td[normalize-space(@class) = \'PROFILE_VIEWER\']")
    private WebElement policyViewerColumn;

    @FindBy(xpath = "//form[contains(@name,\'KeyActions\')]")
    private WebElement keyActionsForm;

    private final String actionListXpath = "(//form[contains("
            + "@name,\'KeyActions\')]//a)[1]";
    @FindBy(xpath = actionListXpath)
    private WebElement firstKeyAction;

    @FindBy(xpath = "//form[contains(@name,\'KeyActions\')]//a")
    private List<WebElement> listOfAllActionsLists;

    @FindBy(xpath = "//tr[contains(@id,\'BatchMatchResult\')]")
    private List<WebElement> listOfWlmMatchRecords;

    @FindBy(xpath = "//a[span[img[contains(@alt,\'Add a note to Alert\')]]]")
    private WebElement plusAddNote;

    public String getUpdatedByValue() {
        return getLabelOrValueByLabelName("Updated By","value");
    }

    public String getAssignedToValue() {
        return getLabelOrValueByLabelName("Assigned To","value");
    }

    public String getAssignedByValue() {
        return getLabelOrValueByLabelName("Assigned By","value");
    }

    public List<String> getValuesOrLabelsFromAlertManagementTab(String required) {
        waits.waitForElementVisibility(assignedTo);
        List<String> listOfAMT = new ArrayList<>();
        listOfAMT.add(getLabelOrValueByLabelName("Updated By",required));
        listOfAMT.add(getLabelOrValueByLabelName("Assigned To",required));
        listOfAMT.add(getLabelOrValueByLabelName("Assigned By",required));
        return listOfAMT;
    }

    public List<Map<String,String>> getListOfCddKyc(List<String> labelList,
                                                            String required) {
        waits.waitForElementVisibility(isPepList);
        return getListOfValuesByLabels(labelList, required);
    }

    public List<String> getListOfSancAndPepManTab(List<String> labelList,
                                                              String required) {
        waits.waitForElementVisibility(assignedTo);
        return getListOfLabelOrValueByLabelList(labelList,required);

    }

    public List<Map<String,String>> getListOfValuesByLabels(List<String> labelList,
                                                            String required) {
        return getListOfMapsLabelOrValueByLabelList(labelList,required);
    }

    private String getLabelOrValueByLabelName(String labelName,String required) {
        String xpathPrefix = "//td[span[contains(.,\'";
        String xpath = "";
        switch (required) {
            case "label":
                xpath = xpathPrefix + labelName
                        + "\')]]//span[contains(@class,\'pairLeft\')]";
                break;
            case "value":
                xpath = xpathPrefix + labelName
                        + "\')]]//span[contains(@class,\'pairRight\')]";
                break;
            default:
                ExceptionHelper.wrongTestValueExc(labelName + " or " + required);
                break;
        }
        WebElement element = driver.findElement(By.xpath(xpath));
        return element.getText().trim();
    }

    private List<Map<String,String>> getListOfMapsLabelOrValueByLabelList(List<String> labelList,String required) {
        List<Map<String,String>> mapList = new ArrayList<>();
        for (String labelName : labelList) {
            Map<String,String> tempMap = new HashMap<>();
            tempMap.put("field",labelName);
            tempMap.put("value",getLabelOrValueByLabelName(labelName,required));
            mapList.add(tempMap);
        }
        return mapList;
    }

    private List<String> getListOfLabelOrValueByLabelList(List<String> labelList,String required) {
        List<String> listFromApp = new ArrayList<>();
        for (String labelName : labelList) {
            listFromApp.add(getLabelOrValueByLabelName(labelName,required));
        }
        return listFromApp;
    }

    public void selectAlertAction(String action) {
        switch (action) {
            case "Assign":
                assignAlertToUser("admin");
                break;
            case "Assign to me":
                assignAlertToMe();
                break;
            case "Close alert with clarification":
                closeAlertForSpecificAction(closeWithClarificationButton);
                break;
            case "Close lack of LCB index":
                closeAlertForSpecificAction(closeAlertNonSuspButton);
                break;
            default:
                System.out.println("Action not found");
                break;
        }
    }

    public void selectAlertAction(String action, AlertDetails alertDetails) {
        switch (action) {
            case "Front Officer Solicitation":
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

    private void clickOnKeyAction(String keyActionName) {
        String xpath = "//form[contains(@name,\'KeyActions\')]//a[contains(.,\'" + keyActionName + "\')]";
        String xpathFirst = "(//form[contains(@name,\'KeyActions\')]//a)[1]";
        waits.waitForElementToBeClickable(firstKeyAction);
        new Actions(driver).pause(3000)
                .moveToElement(driver.findElement(By.xpath(xpathFirst)))
                .pause(3000)
                .moveToElement(driver.findElement(By.xpath(xpath)))
                .click(driver.findElement(By.xpath(xpath)))
                .build()
                .perform();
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
        String path = "//form[@name=\"EIM_AlertKeyActionForm\"]//span[text()=\"" + buttonName + "\"]";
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

    public boolean areAllKeyActionButtonsEnabled() {
        for (WebElement element : listOfAllActionsLists) {
            if (element.getClass().toString().contains("disabled")) {
                logger.error("Key Action " + element.getText() + " is disabled;");
                return false;
            }
        }
        return true;
    }

    public List<String> getListOfActions() {
        List<String> listOfReasons = new ArrayList<>();
        String reason;
        waits.waitForElementVisibility(keyActionsForm);
        try {
            for (WebElement elem : listOfAllActionsLists) {
                reason = elem.getText();
                if (!reason.isEmpty()) {
                    listOfReasons.add(reason);
                }
            }
        } catch (org.openqa.selenium.NoSuchElementException e) {
            logger.info("Action are empty or not found");
        }
        return listOfReasons;
    }

    public void performKeyAction(String keyActionName) {
        List<String> listOfActions = getListOfActions();
        if (listOfActions.contains(keyActionName)) {
            clickOnKeyAction(keyActionName);
        } else {
            ExceptionHelper.wrongTestValueExc(getListOfActions().toString());
        }
    }

    public void takeNoteOfAllMatchesSection() {
        List<WlmListRecord> allMatches = getAllMatches(listOfWlmMatchRecords);
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        scenarioDataContainer.putWlmValue(allMatches);
    }

    private List<WlmListRecord> getAllMatches(List<WebElement> recordsList) {
        List<WlmListRecord> resultRecordsList = new ArrayList<>();
        for (WebElement element : recordsList) {
            String reasonValue = getValueFromWlmMatchesByClassName(element, "ReasonValue");
            String watchListName = getValueFromWlmMatchesByClassName(element, "WatchListName");
            String matchSummary = getValueFromWlmMatchesByClassName(element, "MatchSummary");
            WlmListRecord wLR = new WlmListRecord(watchListName,matchSummary,reasonValue);
            resultRecordsList.add(wLR);
        }
        return resultRecordsList;
    }

    public List<String> getListOfIsExcludedFromAllMatches() {
        List<String> isExcludedList = new ArrayList<>();
        for (WebElement element : listOfWlmMatchRecords) {
            isExcludedList.add(getValueFromWlmMatchesByClassName(element,"Excluded"));
        }
        return isExcludedList;
    }

    private String getValueFromWlmMatchesByClassName(WebElement element, String className) {
        return element.findElement(By.xpath("//td[contains(@class,\'"
                + className + "\')]")).getText();
    }

    public boolean isErrorPromptVisibleWithText(String promptMessage) {
        WebElement element = driver.findElement(By.xpath("//div[contains(@class,\'error\')]"));
        return checkIsPromptVisibleByWebElementAndMessage(element,promptMessage);
    }

    public void clickOnTabWithName(String tabName) {
        WebElement element = driver.findElement(By.xpath("//ul[contains(@class,'multipleTabs')]/li[contains(.,\'"
                + tabName + "\')]/a"));
        waits.waitForElementVisibility(element);
        waits.waitForElementToBeClickableAndClick(element);
    }

    public void clickOnAddNote() {
        waits.waitForElementVisibility(plusAddNote);
        waits.waitForElementToBeClickableAndClick(plusAddNote);
    }

    public void clickOnButtonByButtonNameUnderAlertAssembleAndView(String buttonName) {
        WebElement webElementByTitleAndMap = mapHelper.getWebElementByTitleAndMap(buttonName,
                MapOfAssembleAndView.getMapOfAnchorTitles());
        waits.waitForElementVisibility(webElementByTitleAndMap);
        waits.waitForElementToBeClickableAndClick(webElementByTitleAndMap);
    }
}