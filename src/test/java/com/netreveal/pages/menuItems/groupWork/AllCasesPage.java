package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.AllCases;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;

import static com.netreveal.support.ScenarioDataContainer.Property.caseId;

public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {
    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

    @FindBy(id = "EIM_SearchCase_1__ORGUNIT_ID")
    private WebElement organizationUnitDropdown;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCreatedDate__FROM")
    private WebElement createdBetweenFrom;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCaseIdentifier_4")
    private WebElement caseIdentifier;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCaseNameIncludes_3")
    private WebElement caseName;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCreatedDate__TO")
    private WebElement createdBetweenTo;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchAlternateCaseId_3")
    private WebElement alternateIdentifier;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchAssignedTo_3")
    private WebElement assignedTo;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchClosedOnTimestamp_3__FROM")
    private WebElement closedBetweenFrom;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchClosedOnTimestamp_3__TO")
    private WebElement closedBetweenTo;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCustomerName_6")
    private WebElement customerName;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchAccName_3")
    private WebElement accountName;

    @FindBy(id = "EIM_SearchCase_1__EIM_AllCases_EmployeeName")
    private WebElement employeeName;

    @FindBy(id = "EIM_SearchCase_1__EIM_CaseSearchCustomerId")
    private WebElement customerId;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchAccountId_4")
    private WebElement accountId;

    @FindBy(id = "EIM_SearchCase_1__EIM_AllCases_EmployeeID")
    private WebElement employeeId;

    @FindBy(id = "EIM_SearchCase_1__DOMAIN_ID")
    private WebElement typeSubTypeDropdown;

    @FindBy(id = "EIM_SearchCase_1__STATUS_ID")
    private WebElement statusDropdown;

    @FindBy(id = "EIM_SearchCase_1__RISK")
    private WebElement riskDropdown;

    @FindBy(id = "EIM_SearchCase_1__PRIORITY")
    private WebElement priorityDropdown;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCaseDescriptionIncludes_3")
    private WebElement description;

    @FindBy(id = "Search_spanicon")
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

    @FindBy(xpath = "//a[contains(@id, 'EIM_LinkedTo_3')]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//a[contains(@id, 'EIM_SearchOtherAttributes')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//a[contains(@id, 'EIM_AllCases_AssignmentAttributes')]")
    private WebElement assignmentAttributesLabel;

    public void fillAllCasesFields(AllCases allCases, List<Map<String, String>> mapList) throws Exception {
        expandAllCollapsedElementsOnPage();
    @FindBy(xpath = "//a[contains(@id,'SearchOtherAttributes')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//div[contains(text(), 'locked')]")
    private WebElement lockedWarning;

    @FindBy(xpath = "//select[contains(@id,'STATUS_ID')]")
    private WebElement caseStatus;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//a[contains(text(),'Assign to me')]")
    private WebElement assignToMe;

    @FindBy(xpath = "(//td[contains(@class,'CASE_NAME')][not(preceding-sibling::td[@class=' ROW_LOCK']/img)]/a)[1]")
    private WebElement firstAvailableCase;

    @FindBy(xpath = "(//td[contains(@class,'CASE_NAME')]/a)[2]")
    private WebElement secondAvailableCase;

    @FindBy(xpath = "(//td[contains(@class,'CASE_NAME')]/a)[3]")
    private WebElement thirdAvailableCase;

    @FindBy(xpath = "//input[contains(@id,'SearchAssignedTo')]")
    private WebElement assignToTextArea;

    @FindBy(xpath = "(//td[contains(@class,'check')][input[contains(@type,'checkbox')]]"
            + "[not(following-sibling::td[@class=' ROW_LOCK']/img)])[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "//span[contains(@id,'AddToMinorGroup')]/img")
    private WebElement linkCaseToNewMinorGroupButton;

    @FindBy(xpath = "//input[contains(@id,'CreateMinorGroupDetails_Name')]")
    private WebElement minorGroupNameField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//span[contains(@id,'Send')]")
    private WebElement sendButton;

    @FindBy(xpath = "//th[contains(@class,'CaseEntitiesMG_Name')]")
    private WebElement minorGroupNameColumn;

    @FindBy(xpath = "//span[contains(@id,'LinkToMinorGroup')]/img[contains(@alt,'Link to existing Minor Group')]")
    private WebElement linkCaseToExistingMinorGroupButton;

    @FindBy(xpath = "(//td[contains(@class,'EIM_Name')]/a)[1]")
    private WebElement firstAvailableMinorGroupName;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//input[contains(@id,'SearchAssignedTo')]")
    private WebElement assignedToField;

    @FindBy(xpath = "//select[contains(@id,'STATUS_ID')]")
    private WebElement caseStatusDropDown;

    @FindBy(xpath = "//select[contains(@id,'ORGUNIT_ID')]")
    private WebElement caseOrgUnitDropDown;

    @FindBy(xpath = "//span[contains(@id,'Assign')]/img")
    private WebElement assignIcon;

    @FindBy(xpath = "//span[contains(@id,'SendEmail')]/img")
    private WebElement sendEmailIcon;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement groupNameField;

    @FindBy(xpath = "//td[contains(@class,'UserNameResults')]/a")
    private WebElement groupNameButton;

    @FindBy(xpath = "//textarea[contains(@id,'Comment')]")
    private WebElement commentFields;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstCaseRow;

    @FindBy(xpath = "//img[contains(@alt,'Link selected cases to current case')]")
    private WebElement linkCaseToCurrentCaseButton;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstEntitiesRow;

    @FindBy(xpath = "//span/img[contains(@alt,'Go back to Case')]")
    private WebElement goBackToCaseButton;

    @FindBy(xpath = "//div[contains(@class,'screenCellContent')]/div[contains(@id,'Email')]")
    private WebElement emailsSection;

    @FindBy(xpath = "//input[contains(@name,'USER_EMAIL')]")
    private WebElement addresseeField;

    @FindBy(xpath = "//textarea[contains(@name,'MESSAGE_BODY')]")
    private WebElement messageBodyField;

    @FindBy(xpath = "//a[contains(@id,'back')]")
    private WebElement backButton;

    public void openSupplementaryAttributesSection() {
        supplementaryAttributesLabel.click();
    }

    public void selectStatus(String status) {
        String path = "//select[contains(@id,'STATUS_ID')]/option[contains(text(),\"" + status + "\")]";
        waits.waitForElementToBeClickable(By.xpath(path));
        utils.selectElementByVisibleText(caseStatus, status);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    private void findElementOnMatchingCaseSection(WebElement element) {
        if (utils.isElementPresent(element)) {
            waits.waitForElementToBeClickableAndClick(element);
        } else {
            while (utils.isElementPresent(nextResultPage)) {
                waits.waitForElementToBeClickableAndClick(nextResultPage);
                if (utils.isElementPresent(element)) {
                    waits.waitForElementToBeClickableAndClick(element);
                    break;
                }
            }
        }
    }

    public void assignToMeCase() {
        findElementOnMatchingCaseSection(assignToMe);
    }

    public boolean isAssignToMeButtonPresent() {
        return utils.isElementPresent(assignToMe);
    }

    public boolean isAppropriateCaseIdPresent() {
        String path = "//td[contains(text(),'" + scenarioDataContainer.getValue("caseId") + "')]";
        long startTime = System.currentTimeMillis();
        while ((System.currentTimeMillis() - startTime) < 360000) {
            driver.navigate().refresh();
            waits.waitForElementVisibility(getHeader());
            if (utils.isElementPresent(By.xpath(path))) {
                return true;
            }
        }
        return false;
    }

    public void selectFirstAvailableCase() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCase);
    }

    public void clickOnFirstCaseName() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCase);
    }

    public void selectAssignment(String assignment) {
        waits.waitForElementVisibility(assignToTextArea);
        assignToTextArea.sendKeys(assignment);
    }

    public void selectFirstAvailableCaseCheckbox() {
        waits.waitForElementToBeClickable(firstAvailableCheckbox);
        firstAvailableCheckbox.click();
    }

    public void clickLinkCaseToNewMinorGroupButton() {
        waits.waitForElementToBeClickableAndClick(linkCaseToNewMinorGroupButton);
    }

    public void fillRequiredToLinkCaseToNewMinorGroupField() {
        waits.waitForElementVisibility(minorGroupNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        minorGroupNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void navigateToTab(String tabName) {
        if (tabName.equals("Task") || tabName.equals("Tasks")) {
            tabName = "Work1";
        } else if (tabName.equals("Case Details")) {
            tabName = "Summary";
        }
        String path = "//a[contains(@id,'AssembleCaseInformation')]/span[contains(@id,'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void navigateToSpecifiedTabInEntitiesTab(String tabName) {
        String path = "//a[contains(@id,'Case')][contains(text(),'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public boolean isNewMinorGroupLinked() {
        String path = "//td[contains(@class,'CaseEntities')]//span[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(minorGroupNameColumn);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkCaseToExistingMinorGroupButton() {
        waits.waitForElementToBeClickableAndClick(linkCaseToExistingMinorGroupButton);
    }

    public void iGetFirstSearchedMinorGroupName() {
        String minorGroupName = firstAvailableMinorGroupName.getText().substring(8);
        scenarioDataContainer.putValue("firstAvailableMinorGroupName", minorGroupName);
    }

    public void selectFirstAvailableMinorGroup() {
        waits.waitForElementToBeClickableAndClick(firstAvailableMinorGroupName);
    }

    public boolean isExistingMinorGroupLinked() {
        String path = "//td[contains(@class,'CaseEntities')]//span[contains(text(),'"
                + scenarioDataContainer.getValue("firstAvailableMinorGroupName") + "')]";
        waits.waitForElementVisibility(minorGroupNameColumn);
        return utils.isElementPresent(By.xpath(path));
    }

    private void expandSupplementaryAttributesLabel() {
        if (!typeSubTypeDropDown.isDisplayed()) {
            supplementaryAttributesLabel.click();
        }
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        new Select(elementDropdown).selectByVisibleText(value);
    }

    public void fillAllCasesFields(AllCases allCases, List<Map<String, String>> mapList) {
        expandSupplementaryAttributesLabel();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Case Identifier":
                        waits.waitForElementVisibility(caseIdentifier);
                        caseIdentifier.clear();
                        if (allCases.getCaseIdentifier().toLowerCase().equals("saved")) {
                            caseIdentifier.sendKeys(scenarioDataContainer.getValue(caseId));
                        } else {
                            caseIdentifier.sendKeys(allCases.getCaseIdentifier());
                        }
                        break;
                    case "Case Name":
                        waits.waitForElementVisibility(caseName);
                        caseName.clear();
                        caseName.sendKeys(allCases.getCaseName());
                        break;
                    case "Created Between From":
                        waits.waitForElementVisibility(createdBetweenFrom);
                        createdBetweenFrom.clear();
                        createdBetweenFrom.sendKeys(allCases.getCreatedBetweenFrom());
                        break;
                    case "Created Between To":
                        waits.waitForElementVisibility(createdBetweenTo);
                        createdBetweenTo.clear();
                        createdBetweenTo.sendKeys(allCases.getCreatedBetweenTo());
                        break;
                    case "Alternate Identifier":
                        waits.waitForElementVisibility(alternateIdentifier);
                        alternateIdentifier.clear();
                        alternateIdentifier.sendKeys(allCases.getAlternateIdentifier());
                        break;
                    case "Assigned To":
                        waits.waitForElementVisibility(assignedTo);
                        assignedTo.clear();
                        assignedTo.sendKeys(allCases.getAssignedTo());
                        break;
                    case "Closed Between From":
                        waits.waitForElementVisibility(closedBetweenFrom);
                        closedBetweenFrom.clear();
                        closedBetweenFrom.sendKeys(allCases.getClosedBetweenFrom());
                        break;
                    case "Closed Between To":
                        waits.waitForElementVisibility(closedBetweenTo);
                        closedBetweenTo.clear();
                        closedBetweenTo.sendKeys(allCases.getClosedBetweenTo());
                        break;
                    case "Customer Name":
                        waits.waitForElementVisibility(customerName);
                        customerName.clear();
                        customerName.sendKeys(allCases.getCustomerName());
                        break;
                    case "Account Name":
                        waits.waitForElementVisibility(accountName);
                        accountName.clear();
                        accountName.sendKeys(allCases.getAccountName());
                        break;
                    case "Employee Name":
                        waits.waitForElementVisibility(employeeName);
                        employeeName.clear();
                        employeeName.sendKeys(allCases.getEmployeeName());
                        break;
                    case "Customer ID":
                        waits.waitForElementVisibility(customerId);
                        customerId.clear();
                        customerId.sendKeys(allCases.getCustomerId());
                        break;
                    case "Account ID":
                        waits.waitForElementVisibility(accountId);
                        accountId.clear();
                        accountId.sendKeys(allCases.getAccountId());
                        break;
                    case "Employee ID":
                        waits.waitForElementVisibility(employeeId);
                        employeeId.clear();
                        employeeId.sendKeys(allCases.getEmployeeId());
                        break;
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropdown);
                        utils.selectElementByVisibleText(typeSubTypeDropdown, allCases.getTypeSubType());
                        break;
                    case "Status":
                        waits.waitForElementVisibility(statusDropdown);
                        utils.selectElementByVisibleText(statusDropdown, allCases.getStatus());
                        break;
                    case "Risk":
                        waits.waitForElementVisibility(riskDropdown);
                        utils.selectElementByVisibleText(riskDropdown, allCases.getRisk());
                        break;
                    case "Organization Unit":
                        waits.waitForElementVisibility(organizationUnitDropdown);
                        utils.selectElementByVisibleText(organizationUnitDropdown, allCases.getOrgUnit());
                        break;
                    case "Priority":
                        waits.waitForElementVisibility(priorityDropdown);
                        utils.selectElementByVisibleText(priorityDropdown, allCases.getPriority());
                        break;
                    case "Description":
                        waits.waitForElementVisibility(description);
                        description.clear();
                        description.sendKeys(allCases.getDescription());
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        selectElementByVisibleText(typeSubTypeDropDown, allCases.getTypeSubType());
                        break;
                    case "Status":
                        waits.waitForElementVisibility(caseStatusDropDown);
                        selectElementByVisibleText(caseStatusDropDown, allCases.getCaseStatus());
                        break;
                    case "Organization Unit":
                        waits.waitForElementVisibility(caseOrgUnitDropDown);
                        selectElementByVisibleText(caseOrgUnitDropDown, allCases.getCaseOrgUnit());
                        break;
                    case "Assigned to":
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(allCases.getAssignedTo());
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

    /**
     *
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
                    clickBackButton();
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

    public void selectFirstNotLockedCase() {
        By firstNotLockedCase = By.xpath("(//table[contains(@id, 'ListCaseSearchResults')]//tbody//tr[not(.//img)]"
                + "//td[contains(concat(' ',normalize-space(@class),' '),'CASE_NAME')]/a)[1]");
        By firstCase = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                + "'CASE_NAME')]/a)[1]");

        waits.waitForElementToBeClickable(firstCase);
        while (!utils.isElementPresent(firstNotLockedCase)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
        waits.waitForElementToBeClickableAndClick(firstNotLockedCase);
    public void selectFirstNotLockedCase() {
        boolean found = false;
        while (!found) {
            By firstNotLockedCase = By.xpath("(//table[contains(@id, 'ListCaseSearchResults')]//tbody//tr[not(.//img)]"
                    + "//td[contains(concat(' ',normalize-space(@class),' '),'CASE_NAME')]/a)[1]");
            By firstCase = By.xpath("(//td[contains(concat(' ',normalize-space(@class),' '),"
                    + "'CASE_NAME')]/a)[1]");
            waits.waitForElementToBeClickable(firstCase);
            while (!utils.isElementPresent(firstNotLockedCase)) {
                waits.waitForElementToBeClickableAndClick(nextResultPage);
            }
            waits.waitForElementToBeClickableAndClick(firstNotLockedCase);
            if (utils.isElementPresent(lockedWarning)) {
                backButton.click();
            } else {
                found = true;
            }
        }
    }

    public void clickAssignIcon() {
        waits.waitForElementToBeClickableAndClick(assignIcon);
    }

    public void selectGroupToWhomCaseWillBeAssigned(String groupName) {
        String name = "%" + groupName + "%";
        groupNameField.clear();
        groupNameField.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(groupNameButton);
    }

    public void fillCommentField() {
        commentFields.sendKeys("BEAST comment");
    }

    public boolean isFirstPresentCaseAssignToUser(String user) {
        if (user.equals("admin")) {
            user = "admin lastname";
        }
        String path = "//table/tbody/tr[1]/td[6][contains(text(),'" + user + "')]";
        waits.waitForElementVisibility(firstCaseRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkCaseToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkCaseToCurrentCaseButton);
    }

    public void navigateBackToCurrentCase() {
        waits.waitForElementToBeClickableAndClick(goBackToCaseButton);
    }

    public void getAvailableCaseName(String rowNumber) {
        waits.waitForElementVisibility(firstAvailableCase);
        switch (rowNumber) {
            case "1":
                scenarioDataContainer.putValue("caseName", firstAvailableCase.getText());
                break;
            case "2":
                scenarioDataContainer.putValue("caseName", secondAvailableCase.getText());
                break;
            case "3":
                scenarioDataContainer.putValue("caseName", thirdAvailableCase.getText());
                break;
            default:
                System.out.println("out of range");
        }
    }

    public void selectCheckbox(String rowNumber) {
        waits.waitForElementVisibility(firstEntitiesRow);
        String path = "(//td[contains(@class,'check')]/label)[" + rowNumber + "]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickSendEmailIcon() {
        waits.waitForElementToBeClickableAndClick(sendEmailIcon);
    }

    public void fillRequiredToSendEmailFields(String addressee) {
        waits.waitForElementVisibility(emailsSection);
        addresseeField.clear();
        addresseeField.sendKeys(addressee);
        String uniqueText = utils.getTextWithUniqueTimestamp("BEAST text");
        messageBodyField.clear();
        messageBodyField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("messageBody", uniqueText);
    }

    public void clickSend() {
        waits.waitForElementToBeClickableAndClick(sendButton);
    }
}
