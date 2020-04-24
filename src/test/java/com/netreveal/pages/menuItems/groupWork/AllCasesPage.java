package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllCases;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.sql.Timestamp;
import java.util.List;
import java.util.Map;

public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {
    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

    @FindBy(xpath = "//a[contains(@id,'SearchOtherAttributes')]")
    private WebElement supplementaryAttributesLabel;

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

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'CASE_NAME')]/a)[1]")
    private WebElement firstAvailableCase;

    @FindBy(xpath = "//input[contains(@id,'SearchAssignedTo')]")
    private WebElement assignToTextArea;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[contains(@type,'checkbox')])[1]")
    private WebElement firstAvailableCaseCheckbox;

    @FindBy(xpath = "//span[contains(@id,'AddToMinorGroup')]/img")
    private WebElement linkCaseToNewMinorGroupButton;

    @FindBy(xpath = "//input[contains(@id,'CreateMinorGroupDetails_Name')]")
    private WebElement minorGroupNameField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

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

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleText = "BEAST text " + timestamp;

    public void openSupplementaryAttributesSection() {
        supplementaryAttributesLabel.click();
    }

    public void selectStatus(String status) {
        String path = "//select[@id=\"EIM_SearchCase_ISP__STATUS_ID\"]/option[contains(text(),\"" + status + "\")]";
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
        waits.waitForElementToBeClickableAndClick(firstAvailableCaseCheckbox);
    }

    public void clickLinkCaseToNewMinorGroupButton() {
        waits.waitForElementToBeClickableAndClick(linkCaseToNewMinorGroupButton);
    }

    public void fillRequiredToLinkCaseToNewMinorGroupField() {
        waits.waitForElementVisibility(minorGroupNameField);
        minorGroupNameField.sendKeys(sampleText);
        scenarioDataContainer.putValue("sampleText", sampleText);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void navigateToTab(String tabName) {
        if ( tabName.equals("Task") || tabName.equals("Tasks") ) {
            tabName = "Work1";
        } else if ( tabName.equals("Alert Details") ) {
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
        String path = "//td[contains(@class,'CaseEntities')]/a[contains(text(),'"
                + scenarioDataContainer.getValue("sampleText") + "')]";
        waits.waitForElementVisibility(minorGroupNameColumn);
        return utils.isElementPresent(By.xpath(path));
    }

    public void clickLinkCaseToExistingMinorGroupButton() {
        waits.waitForElementToBeClickableAndClick(linkCaseToExistingMinorGroupButton);
    }

    public void iGetFirstSearchedMinorGroupName() {
        String minorGroupName = firstAvailableMinorGroupName.getText().substring(8);
        scenarioDataContainer.putValue("firstAvailableMinorGroupName",minorGroupName);
    }

    public void selectFirstAvailableMinorGroup() {
        waits.waitForElementToBeClickableAndClick(firstAvailableMinorGroupName);
    }

    public boolean isExistingMinorGroupLinked() {
        String path = "//td[contains(@class,'CaseEntities')]/a[contains(text(),'"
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
}