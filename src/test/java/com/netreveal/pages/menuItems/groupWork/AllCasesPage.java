package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.pages.AllCases;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.NotFoundException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {

    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

    @FindBy(xpath = "//a[contains(@id,'SearchOtherAttributes')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//p[contains(text(), 'locked')]")
    private WebElement lockedWarning;

    @FindBy(xpath = "//select[contains(@id,'STATUS_ID')]")
    private WebElement caseStatus;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeSelect;

    @FindBy(xpath = "//input[@title='Type/Sub-Type']//following-sibling::button")
    private WebElement subTypeSelect;

    @FindBy(xpath = "(//td[contains(@class,'STATUS')])[1]")
    private WebElement firstCaseStatus;

    @FindBy(xpath = "//select[contains(@id,'RISK')]")
    private WebElement riskDropDown;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;

    @FindBy(xpath = "//a[contains(@id,'interactiveListTable_next')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//a[contains(text(),'Assign to me')]")
    private WebElement assignToMe;

    @FindBy(xpath = "(//td[contains(@class,'CASE_NAME')][not(preceding-sibling::"
            + "td[contains(@class,'ROW_LOCK')]/img)]/a)[1]")
    private WebElement firstAvailableCaseName;

    @FindBy(xpath = "(//tr[td[contains(@class,'cell_sys_sm_field_configuration_valid') and normalize-space()='Yes']]/td[contains(@class,'cell_sys_sm_field_configuration_id')]/a)[1]")
    private WebElement firstActiveConfiguration;

    @FindBy(xpath = "//input[contains(@id,'CreatedDate__FROM')]")
    private WebElement dateFrom;

    @FindBy(xpath = "(//td[contains(@class,'CASE_NAME')][not(preceding-sibling::"
            + "td[contains(@class,'ROW_LOCK')]/img)]/a)[2]")
    private WebElement secondAvailableCase;

    @FindBy(xpath = "(//td[contains(@class,'CASE_NAME')][not(preceding-sibling::"
            + "td[contains(@class,'ROW_LOCK')]/img)]/a)[3]")
    private WebElement thirdAvailableCase;

    @FindBy(xpath = "//input[contains(@id,'SearchAssignedTo')]")
    private WebElement assignToTextArea;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListCaseSearch')]/tbody/tr"
            + "[not(td/img[@alt='Row locked'])]/td/label)[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "(//td[contains(@class,'CASE_IDENTIFIER')]"
            + "[not(preceding-sibling::td[contains(@class,'ROW_LOCK')]/img)])[1]")
    private WebElement firstAvailableCaseId;

    @FindBy(xpath = "//td[contains(@class,'ROW_LOCK')]/img")
    private WebElement lockIcon;

    @FindBy(xpath = "//span[contains(@id,'AddToMinorGroup')]/img")
    private WebElement linkCaseToNewMinorGroupButton;

    @FindBy(xpath = "//input[contains(@id,'CaseIdentifier')]")
    private WebElement caseIdField;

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

    @FindBy(xpath = "//span/input[contains(@id, 'CaseName')]")
    private WebElement caseName;

    @FindBy(xpath = "//span[contains(@id,'SendEmail')]/img")
    private WebElement sendEmailIcon;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement userNameField;

    @FindBy(xpath = "//td[contains(@class,'UserNameResults')]/a")
    private WebElement userNameButton;

    @FindBy(xpath = "//textarea[contains(@id,'Comment')]")
    private WebElement commentFields;

    @FindBy(xpath = "(//tr[contains(@role,'row')][contains(@class,'odd')])[1]")
    private WebElement firstCaseRow;

    @FindBy(xpath = "(//tr[contains(@class,'odd')])")
    private WebElement firstCaseRowInTable;

    @FindBy(xpath = "//img[contains(@alt,'Link selected cases to current case')]")
    private WebElement linkCaseToCurrentCaseButton;

    @FindBy(xpath = "//span[contains(@id,'LinkCustomer')]/img"
            + " | //img[contains(@alt,'Link Customer')]"
            + " | //img[contains(@alt,'Link customer')]")
    private WebElement linkCustomerMassActionButton;

    @FindBy(xpath = "//span[contains(@id,'LinkTransaction')]/img"
            + " | //img[contains(@alt,'Link Transaction')]"
            + " | //img[contains(@alt,'Link transaction')]")
    private WebElement linkTransactionMassActionButton;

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

    @FindBy(xpath = "//span[contains(@class,'chevron-right')]")
    private WebElement nextPageButton;

    @FindBy(xpath = "//select[contains(@name,'REASON_CODE')]")
    private WebElement reasonDropdown;

    @FindBy(xpath = "//input[contains(@id, 'AlternateCaseId')]")
    private WebElement altCaseIdField;

    @FindBy(xpath = "(//table[contains(@id, 'ListCaseSearchResults')]//tbody//tr[not(.//img)]"
            + "//td[contains(concat(' ',normalize-space(@class),' '),'CASE_NAME')]/a)[1]")
    private WebElement firstNotLockedCase;

    @FindBy(xpath = "//div//tbody//td[@class=' SOURCE_PAYM_NUM']")
    private List<WebElement> paymentIds;

    @FindBy(xpath = "//input[contains(@id, 'CreatedDate__FROM')]")
    private WebElement createdBetweenFromInput;

    @FindBy(xpath = "//button[@data-handler='today']")
    private WebElement todayButton;

    @FindBy(xpath = "//a[@title='Closed']")
    private WebElement closedMassAction;

    public void openSupplementaryAttributesSection() {
        supplementaryAttributesLabel.click();
    }

    public void selectStatus(String status) {
        String path = "//select[contains(@id,'STATUS_ID')]/option[contains(text(),\"" + status + "\")]";
        waits.waitForElementToBeClickable(By.xpath(path));
        utils.chooseValueFromSelectDropdown(caseStatus, status);
    }

    public void selectTypeSubtype(String typeSubtype) {
        String path = "//select[contains(@id,'DOMAIN_ID')]/option[contains(text(),\"" + typeSubtype + "\")]";
        waits.waitForElementToBeClickable(By.xpath(path));
        utils.chooseValueFromSelectDropdown(typeSubTypeSelect, typeSubtype);
    }

    public void selectSubtype(String typeSubtype) {
        waits.waitForElementToBeClickable(subTypeSelect);
        utils.moveToAndClickActionForElement(subTypeSelect);
        String path = "//input[@title='Type/Sub-Type']//following-sibling::ul//li//a[text()=\"" + typeSubtype + "\"]";
        waits.waitForElementToBeClickable(driver.findElement(By.xpath(path)));
        utils.moveToAndClickActionForElement(driver.findElement(By.xpath(path)));
    }

    public void selectSubtypeType() {
        String actualPaymentId = scenarioDataContainer.getValue("paymentId");

        for (WebElement paymentId : paymentIds) {
            String idValue = paymentId.getText();
            if (idValue != null && !idValue.trim().isEmpty() && idValue.contains(actualPaymentId)) {
                try {
                    WebElement alertIdElement = paymentId.findElement(By.xpath("//preceding-sibling::td[@class=' ALERT_IDENTIFIER']//a"));
                    String alertId = alertIdElement.getText();
                    if (alertId != null && !alertId.trim().isEmpty() && alertId.startsWith("PF_")) {
                        alertIdElement = paymentId.findElement(By.xpath("//preceding-sibling::td[@class=' ALERT_IDENTIFIER']//a"));
                        alertIdElement.click();
                    }
                } catch (Exception e) {
                    continue;
                }
            }
        }
    }

    public boolean isRelatedAlertWithSamePaymentIdPresent() {
        String actualPaymentId = scenarioDataContainer.getValue("paymentId");
        if (paymentIds.isEmpty()) {
            return false;
        }
        for (WebElement paymentId : paymentIds) {
            String idValue = paymentId.getText();
            if (idValue != null && !idValue.trim().isEmpty() && idValue.contains(actualPaymentId)) {
                try {
                    WebElement alertIdElement = paymentId.findElement(By.xpath("//ancestor::tr//td[contains(@class, 'ALERT_IDENTIFIER sorting_1')]"));
                    String alertId = alertIdElement.getText();
                    if (alertId != null && !alertId.trim().isEmpty() && (alertId.contains("WER") || alertId.contains("PF_"))) {
                        return true;
                    }
                } catch (Exception e) {
                    continue;
                }
            }
        }
        return false;
    }

    public void fillCaseName(String caseNameValue) {
        caseName.clear();
        caseName.sendKeys(caseNameValue);
    }

    public void selectType(String type) {
        String path = "//select[contains(@id,'DOMAIN_ID')]/option[contains(text(),\"" + type + "\")]";
        waits.waitForElementToBeClickable(By.xpath(path));
        utils.chooseValueFromSelectDropdown(typeSubTypeSelect, type);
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
        By firstAvailableUnlockedCase = By.xpath("(//td[contains(@class,'CASE_NAME')]"
                + "[not(preceding-sibling::td[contains(@class,'ROW_LOCK')]/img)]/a)[1]");
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClickSafely(firstAvailableUnlockedCase);
    }

    public void waitForFirstCaseToBeUnlocked() {
        try {
            for (int i = 0; i <= 5; i++) {
                if (!utils.isElementPresent(lockIcon)) {
                    break;
                } else if (i == 10) {
                    throw new Exception("Case is still locked.");
                }
                waits.waitForSeconds("10");
                searchButton.click();
            }
        } catch (Exception ex) {
            throw new RuntimeException(ex.getMessage());
        }
    }

    public void clickOnFirstCaseName() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCaseName);
    }

    public void clickOnFirstConfiguration() {
        waits.waitForElementToBeClickableAndClick(firstActiveConfiguration);
    }

    public void selectAssignment(String assignment) {
        waits.waitForElementVisibility(assignToTextArea);
        assignToTextArea.sendKeys(assignment);
    }

    public void selectFirstAvailableCaseCheckbox() {
        waits.waitForElementToBeClickable(firstAvailableCheckbox);
        firstAvailableCheckbox.click();
    }

    public void storeCaseId() {
        scenarioDataContainer.putValue("caseId", firstAvailableCaseId.getText());
    }

    public void storeAltCaseId() {
        waits.waitForElementVisibility(altCaseIdField);
        scenarioDataContainer.putValue("altCaseID", altCaseIdField.getText());
    }

    public void clickLinkCaseToNewMinorGroupButton() {
        waits.waitForElementToBeClickableAndClick(linkCaseToNewMinorGroupButton);
    }

    public void clickClearButton() {
        waits.waitForElementToBeClickableAndClick(clearButton);
    }

    public void iWaitRefreshAndCheckStatusTenTimesForSeconds(String statusName, int seconds) {
        String currentStatus;
        try {
            for (int i = 0; i <= seconds; i++) {
                searchButton.click();
                currentStatus = firstCaseStatus.getText();
                if (currentStatus.equals(statusName)) {
                    break;
                } else if (i == seconds) {
                    throw new NotFoundException("FAIL - could not find expected status");
                }
                waits.waitForSeconds("1");
            }
        } catch (InterruptedException ex) {
            throw new RuntimeException(ex.getMessage());
        }
    }

    public void fillRequiredToLinkCaseToNewMinorGroupField() {
        waits.waitForElementVisibility(minorGroupNameField);
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        minorGroupNameField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("sampleText", uniqueText);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
        int counter = 0;
        while (isEntityLockedNotificationPresent() && counter < 10) {
            waits.waitForElementToBeClickableAndClick(saveButton);
            counter++;
        }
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
        String minorGroup = scenarioDataContainer.getValue("sampleText");
        String path = "//td[contains(@class,'CaseEntities')]//span[contains(text(),'"
                + minorGroup + "')]";
        waits.waitForElementVisibility(minorGroupNameColumn);
        boolean isNextPagePresent = utils.isElementPresent(nextPageButton);
        if (!isNextPagePresent) {
            return utils.isElementPresent(By.xpath(path));
        } else {
            while (isNextPagePresent) {
                if (utils.isElementPresent(By.xpath(path))) {
                    return utils.isElementPresent(By.xpath(path));
                }
                if (utils.isElementPresent(nextPageButton) && nextPageButton.isDisplayed()) {
                    nextPageButton.click();
                    try {
                        Thread.sleep(2000);
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }
                }
                isNextPagePresent = utils.isElementPresent(nextPageButton);
            }
        }
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkCaseToExistingMinorGroupButton() {
        waits.waitForElementToBeClickableAndClick(linkCaseToExistingMinorGroupButton);
    }

    public void iGetFirstSearchedMinorGroupName() {
        String minorGroupName = firstAvailableMinorGroupName.getText().substring(8);
        scenarioDataContainer.putValue("minorGroupName", minorGroupName);
    }

    public void selectFirstAvailableMinorGroup() {
        waits.waitForElementToBeClickableAndClick(firstAvailableMinorGroupName);
    }

    public boolean isExistingMinorGroupLinked() {
        String path = "//td//span[contains(text(),'" + scenarioDataContainer.getValue("minorGroupName") + "')]";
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
                    case "Date From":
                        waits.waitForElementVisibility(dateFrom);
                        dateFrom.clear();
                        dateFrom.sendKeys(allCases.getDateFrom());
                        break;
                    case "Risk":
                        waits.waitForElementVisibility(riskDropDown);
                        selectElementByVisibleText(riskDropDown, allCases.getRisk());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    public void goToNextPageIfNotLockedCaseIsNotPresent() {
        waits.waitForProcessingToFinish(processingTable);
        while (!utils.isElementPresent(firstNotLockedCase)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
    }

    public void selectFirstNotLockedCase() throws InterruptedException {
        goToNextPageIfNotLockedCaseIsNotPresent();
        waits.waitForElementToBeClickableAndClick(firstNotLockedCase);
        int counter = 0;
        while (isEntityLockedNotificationPresent() && counter < 5) {
            clickBackButton();
            goToNextPageIfNotLockedCaseIsNotPresent();
            waits.waitForElementToBeClickableAndClick(firstNotLockedCase);
            counter++;
        }
    }

    public void clickAssignIcon() throws InterruptedException {
        waits.waitForElementToBeClickableAndClick(assignIcon);
    }

    public void selectUserToWhomCaseWillBeAssigned(String userName) {
        String name = "%" + userName + "%";
        userNameField.clear();
        userNameField.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(userNameButton);
    }

    public void fillCommentField() {
        commentFields.sendKeys("Test comment");
    }

    public boolean isFirstPresentCaseAssignToUser(String user) {
        if (user.equals("admin")) {
            user = "admin lastname";
        }
        String path = "//table/tbody/tr[1]/td[6][contains(text(),'" + user + "')]";
        waits.waitForElementVisibility(firstCaseRow);
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isCaseAssignedToUser(String caseName, String assignedUser) {
        String path = "//tr[.//td[contains(@class,'CASE_NAME') and normalize-space()='" + caseName + "']]"
                + "/td[contains(@class,'ASSIGNED_TO') and contains(normalize-space(),'" + assignedUser + "')]";
        waits.waitForElementVisibility(firstCaseRowInTable);
        return utils.isElementPresent(By.xpath(path));
    }

    public void searchCaseByIdForAssignmentVerification(String caseId) {
        waits.waitForProcessingToFinish(processingTable);
        if (utils.isElementPresent(clearButton)) {
            waits.waitForElementToBeClickableAndClick(clearButton);
            waits.waitForProcessingToFinish(processingTable);
        }
        waits.waitForElementVisibility(caseIdField);
        caseIdField.clear();
        caseIdField.sendKeys(caseId);
        clickSearch();
    }

    public boolean isCaseAssignedToUserInSearchResults(String caseId, String user) {
        String normalizedCaseId = normalizeTextForComparison(caseId);
        String expectedUser = normalizeTextForComparison(user);
        String rowXpath = "//tr[.//td[contains(@class,'CASE_IDENTIFIER')]//*[normalize-space()="
                + xpathLiteral(normalizedCaseId) + "]"
                + " or .//td[contains(@class,'CASE_IDENTIFIER') and normalize-space()="
                + xpathLiteral(normalizedCaseId) + "]]";
        String assignedToCellXpath = rowXpath + "//td[contains(@class,'ASSIGNED_TO')]";
        waits.waitForProcessingToFinish(processingTable);
        if (!utils.isElementPresent(By.xpath(assignedToCellXpath))) {
            return false;
        }
        String actualAssignedTo = normalizeTextForComparison(driver.findElement(By.xpath(assignedToCellXpath)).getText());
        return actualAssignedTo.equalsIgnoreCase(expectedUser) || actualAssignedTo.contains(expectedUser);
    }

    private String xpathLiteral(String value) {
        if (!value.contains("'")) {
            return "'" + value + "'";
        }
        if (!value.contains("\"")) {
            return "\"" + value + "\"";
        }
        return "concat('" + value.replace("'", "', \"'\", '") + "')";
    }

    private String normalizeTextForComparison(String value) {
        if (value == null) {
            return "";
        }
        return value
                .replace('\u00A0', ' ')
                .replace("\u200B", "")
                .replace("\u200C", "")
                .replace("\u200D", "")
                .replace("\uFEFF", "")
                .replaceAll("\\s+", " ")
                .trim();
    }

    public void openCaseByCaseName(String caseName) {
        utils.waitForTableProcessingToFinish();
        String exactMatchPath = "//tr[.//td[contains(@class,'CASE_NAME') and normalize-space()='" + caseName + "']]"
                + "//td[contains(@class,'CASE_NAME')]/a";
        if (utils.isElementPresent(By.xpath(exactMatchPath))) {
            waits.waitForElementToBeClickableAndClick(By.xpath(exactMatchPath));
            return;
        }
        String containsMatchPath = "(//tr[.//td[contains(@class,'CASE_NAME') and contains(normalize-space(),'" + caseName + "')]]"
                + "//td[contains(@class,'CASE_NAME')]/a)[1]";
        if (!utils.isElementPresent(By.xpath(containsMatchPath))) {
            throw new AssertionError("No case row found for case name: " + caseName);
        }
        waits.waitForElementToBeClickableAndClick(By.xpath(containsMatchPath));
    }

    public void openCaseByCaseId(String caseId) {
        utils.waitForTableProcessingToFinish();
        String path = "//tr[.//td[contains(@class,'CASE_IDENTIFIER') and normalize-space()='" + caseId + "']]"
                + "//td[contains(@class,'CASE_NAME')]/a";
        if (!utils.isElementPresent(By.xpath(path))) {
            throw new AssertionError("No case row found for case ID: " + caseId);
        }
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickLinkCaseToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkCaseToCurrentCaseButton);
    }

    public void clickLinkCustomerMassActionIcon() {
        waits.waitForElementToBeClickableAndClick(linkCustomerMassActionButton);
    }

    public void clickLinkTransactionMassActionIcon() {
        waits.waitForElementToBeClickableAndClick(linkTransactionMassActionButton);
    }

    public void navigateBackToCurrentCase() {
        waits.waitForElementToBeClickableAndClick(goBackToCaseButton);
    }

    public void getAvailableCaseName(String rowNumber) {
        waits.waitForElementVisibility(firstAvailableCaseName);
        switch (rowNumber) {
            case "1":
                scenarioDataContainer.putValue("caseName", firstAvailableCaseName.getText());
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
        String uniqueText = utils.getTextWithUniqueTimestamp("Test text");
        messageBodyField.clear();
        messageBodyField.sendKeys(uniqueText);
        scenarioDataContainer.putValue("messageBody", uniqueText);
    }

    public void clickSend() {
        waits.waitForElementToBeClickableAndClick(sendButton);
    }

    public boolean isLabelPresent(String label) {
        String path = "//div[contains(@class,'success')]/p[contains(text(),'" + label + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void fillDateFromField(String date) {
        dateFrom.clear();
        dateFrom.sendKeys(date);
    }

    public void fillCaseIdField(String caseId) {
        caseIdField.clear();
        caseIdField.sendKeys(caseId);
    }

    public void selectReason(String reason) {
        waits.waitForElementToBeClickableAndClick(reasonDropdown);
        String reasonOptionPath = "//select[contains(@name,'REASON_CODE')]/option[contains(text(),'" + reason + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(reasonOptionPath));
    }

    public void fillAlternativeCaseIdField(String altCaseId) {
        altCaseIdField.clear();
        altCaseIdField.sendKeys(altCaseId);
    }

    public void iOpenSectionWithTextIfItIsNotOpened(String text) {
        String expanded = "//a[contains(@class,'expanded')]/following-sibling::span[contains(text(),'" + text + "')]";
        boolean isSectionOpened = driver.findElements(By.xpath(expanded)).isEmpty();
        if (isSectionOpened) {
            String collapsed = "//a[contains(@class,'collapsed') and "
                    + "following-sibling::span[contains(text(),'" + text + "')]]";
            driver.findElement(By.xpath(collapsed)).click();
        }
    }

    public void selectCasesCreatedBetweenFromToday() {
        waits.waitForElementToBeClickableAndClick(createdBetweenFromInput);
        waits.waitForElementToBeClickableAndClick(todayButton);
    }

    public void openFirstNotLockedCaseWithStatus(String status) {
        String path = "(//tr[.//td[contains(@class,'STATUS') and normalize-space(.)='" + status + "'] and .//td[contains(@class,'ROW_LOCK') and not(img)]]/td[contains(@class,'CASE_NAME')]/a)[1]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void selectMultipleNonLockedCaseCheckboxes(String noOfCases, String status) {
        scenarioDataContainer = ScenarioDataContainer.getInstance();
        List<String> caseNames = new ArrayList<>();
        scenarioDataContainer.putList("rtmCaseNames", caseNames);
        int numberOfCases = Integer.parseInt(noOfCases);
        utils.waitForTableProcessingToFinish();
        List<WebElement> allCheckboxes = driver.findElements(By.xpath("//tr[.//td[contains(@class,'STATUS') and normalize-space(.)='" + status + "'] and .//td[contains(@class,'ROW_LOCK') and not(img)]]/td[contains(@class,'CASE_NAME')]/preceding-sibling::td[input[@type='checkbox']]"));
        if (allCheckboxes.size() < numberOfCases) {
            throw new AssertionError("Not enough cases available in status '" + status + "'. Required: " + numberOfCases + ", but found: " + allCheckboxes.size());
        }
        for (int rowIndex = 1; rowIndex <= numberOfCases; rowIndex++) {
            String checkboxXpath = "(//tr[.//td[contains(@class,'STATUS') and normalize-space(.)='" + status + "'] and .//td[contains(@class,'ROW_LOCK') and not(img)]]/td[contains(@class,'CASE_NAME')]/preceding-sibling::td[input[@type='checkbox']])[" + rowIndex + "]";
            String caseNameXpath = "(//tr[.//td[contains(@class,'STATUS') and normalize-space(.)='" + status + "'] and .//td[contains(@class,'ROW_LOCK') and not(img)]]/td[contains(@class,'CASE_NAME')])[" + rowIndex + "]";
            waits.waitForElementToBeClickableAndClick(By.xpath(checkboxXpath));
            String caseName = driver.findElement(By.xpath(caseNameXpath)).getText();
            caseNames.add(caseName);
        }
        System.out.println("rtmCaseNames content: " + scenarioDataContainer.getList("rtmCaseNames"));
    }

    public String selectNonLockedCaseCheckboxByCaseIdWithStatus(String caseId, String status) {
        utils.waitForTableProcessingToFinish();
        String rowXpath = "//tr[.//td[contains(@class,'CASE_IDENTIFIER') and normalize-space()='" + caseId + "']"
                + " and .//td[contains(@class,'STATUS') and normalize-space()='" + status + "']"
                + " and .//td[contains(@class,'ROW_LOCK') and not(img)]]";
        if (!utils.isElementPresent(By.xpath(rowXpath))) {
            throw new AssertionError("Case with ID '" + caseId + "' is not available as non locked in status '" + status + "'");
        }
        String checkboxXpath = rowXpath + "/td[contains(@class,'CASE_NAME')]/preceding-sibling::td[input[@type='checkbox']]";
        String caseNameXpath = rowXpath + "/td[contains(@class,'CASE_NAME')]/a";
        waits.waitForElementToBeClickableAndClick(By.xpath(checkboxXpath));
        return driver.findElement(By.xpath(caseNameXpath)).getText().trim();
    }

    public void selectCaseCheckboxByCaseId(String caseId) {
        utils.waitForTableProcessingToFinish();
        String normalizedCaseId = caseId == null ? "" : caseId.trim();
        String rowXpath = "//tr[.//td[contains(@class,'CASE_IDENTIFIER') and normalize-space(.)="
                + xpathLiteral(normalizedCaseId) + "]]";
        if (!utils.isElementPresent(By.xpath(rowXpath))) {
            throw new AssertionError("No case row found for case ID: " + normalizedCaseId);
        }
        String checkboxInputXpath = rowXpath
                + "/td[contains(@class,'CASE_NAME')]/preceding-sibling::td//input[@type='checkbox']";
        String checkboxLabelXpath = rowXpath
                + "/td[contains(@class,'CASE_NAME')]/preceding-sibling::td//label";
        waits.waitForElementVisibility(By.xpath(checkboxInputXpath), 10);
        WebElement checkbox = driver.findElement(By.xpath(checkboxInputXpath));
        if (!checkbox.isSelected()) {
            WebElement checkboxLabel = driver.findElement(By.xpath(checkboxLabelXpath));
            JavascriptExecutor executor = (JavascriptExecutor) driver;
            executor.executeScript("arguments[0].scrollIntoView(true);", checkboxLabel);
            waits.waitForElementToBeClickableAndClick(checkboxLabel);
        }
    }

    public void selectCaseCheckboxByCaseIdUsingSearch(String caseId) {
        waits.waitForProcessingToFinish(processingTable);
        String normalizedCaseId = caseId == null ? "" : caseId.trim();
        if (normalizedCaseId.isEmpty()) {
            throw new AssertionError("Case ID is empty and cannot be used for selection");
        }

        if (utils.isElementPresent(clearButton)) {
            waits.waitForElementToBeClickableAndClick(clearButton);
            waits.waitForProcessingToFinish(processingTable);
        }

        waits.waitForElementVisibility(caseIdField);
        caseIdField.clear();
        caseIdField.sendKeys(normalizedCaseId);
        clickSearch();
        waits.waitForProcessingToFinish(processingTable);

        String rowXpath = "//tr[.//td[contains(@class,'CASE_IDENTIFIER')]//*[normalize-space()="
                + xpathLiteral(normalizedCaseId) + "]"
                + " or .//td[contains(@class,'CASE_IDENTIFIER') and normalize-space()="
                + xpathLiteral(normalizedCaseId) + "]]";
        if (!utils.isElementPresent(By.xpath(rowXpath))) {
            throw new AssertionError("No case row found for case ID: " + normalizedCaseId);
        }

        String checkboxLabelXpath = rowXpath + "/td[contains(@class,'CASE_NAME')]/preceding-sibling::td//label";
        waits.waitForElementToBeClickableAndClickSafely(By.xpath(checkboxLabelXpath));
        waits.waitForProcessingToFinish(processingTable);
    }

    public void selectCaseCheckboxByCaseIdAcrossPages(String caseId) {
        waits.waitForProcessingToFinish(processingTable);
        String normalizedCaseId = caseId == null ? "" : caseId.trim();
        if (normalizedCaseId.isEmpty()) {
            throw new AssertionError("Case ID is empty and cannot be used for selection");
        }

        for (int page = 0; page < 30; page++) {
            if (trySelectCaseCheckboxInCurrentPage(normalizedCaseId)) {
                return;
            }

            if (!utils.isElementPresent(nextResultPage)) {
                break;
            }

            String firstRowBeforeNext = getFirstCaseIdentifierSnapshot();
            waits.waitForElementToBeClickableAndClick(nextResultPage);
            waits.waitForProcessingToFinish(processingTable);
            String firstRowAfterNext = getFirstCaseIdentifierSnapshot();
            if (!firstRowBeforeNext.isEmpty() && firstRowBeforeNext.equals(firstRowAfterNext)) {
                break;
            }
        }

        throw new AssertionError("No case row found for case ID: " + normalizedCaseId);
    }

    private boolean trySelectCaseCheckboxInCurrentPage(String normalizedCaseId) {
        String rowXpath = "//tr[.//td[contains(@class,'CASE_IDENTIFIER')]//*[normalize-space()="
                + xpathLiteral(normalizedCaseId) + "]"
                + " or .//td[contains(@class,'CASE_IDENTIFIER') and normalize-space()="
                + xpathLiteral(normalizedCaseId) + "]]";
        if (!utils.isElementPresent(By.xpath(rowXpath))) {
            return false;
        }
        String checkboxLabelXpath = rowXpath + "/td[contains(@class,'CASE_NAME')]/preceding-sibling::td//label";
        waits.waitForElementToBeClickableAndClickSafely(By.xpath(checkboxLabelXpath));
        waits.waitForProcessingToFinish(processingTable);
        return true;
    }

    private String getFirstCaseIdentifierSnapshot() {
        By firstCaseIdentifierBy = By.xpath("(//td[contains(@class,'CASE_IDENTIFIER')])[1]");
        if (!utils.isElementPresent(firstCaseIdentifierBy)) {
            return "";
        }
        return normalizeTextForComparison(driver.findElement(firstCaseIdentifierBy).getText());
    }

    public void iClickOnClosedMassAction() {
        waits.waitForElementToBeClickableAndClick(closedMassAction);
    }
}