package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.sql.Timestamp;

public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {
    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

    @FindBy(id = "EIM_SearchCase_1__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM_SearchOtherAttributes")
    private WebElement supplementaryAttributesLabel;

    @FindBy(id = "EIM_SearchCase_ISP__STATUS_ID")
    private WebElement caseStatus;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(id = "clear_spanicon")
    private WebElement clearButton;

    @FindBy(id = "EIM_ListCaseSearchResults_ISP_interactiveListTable_next")
    private WebElement nextResultPage;

    @FindBy(id = "EIM_buttonSection_14EIM_Toolbar_Item_1685_button70_spanicon")
    private WebElement myTasks;

    @FindBy(xpath = "//a[contains(text(),'Assign to me')]")
    private WebElement assignToMe;

    @FindBy(id = "AML_CaseDetails_v32AML__CaseSummary_Update_v3210_spanicon")
    private WebElement buttonUpdateCaseDetails;

    @FindBy(xpath = "//a[contains(text(),'BEAST')]")
    private WebElement caseNameButton;

    @FindBy(id = "EIM_SearchCase_ISP__EIM_SearchCaseNameIncludes_3")
    private WebElement caseName;

    @FindBy(xpath = "//img[contains(@alt, 'Refresh')]")
    private WebElement refreshButton;

    @FindBy(id = "EIM__SearchCase_Search__EIM_SearchCases_CaseIdentifier")
    private WebElement searchCaseId;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'CASE_NAME')]/a)[1]")
    private WebElement firstAvailableCase;

    @FindBy(xpath = "//input[@id='EIM_SearchCase_ISP__EIM_SearchAssignedTo_3']")
    private WebElement assignToTextArea;

    @FindBy(xpath = "(//td[contains(@class,'check')]/input[@type='checkbox'])[1]")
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

    private Timestamp timestamp = new Timestamp(System.currentTimeMillis());

    private String sampleText = "BEAST text " + timestamp;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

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

    public void fillSearchCaseIdField(String id) {
        searchCaseId.clear();
        searchCaseId.sendKeys(id);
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
}