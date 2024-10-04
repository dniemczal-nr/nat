package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class AllMinorGroupsPage extends CommonNetRevealPage<AllMinorGroupsPage> {

    @FindBy(xpath = "//input[contains(@id,'CreateMinorGroupDetails_Name')]")
    private WebElement nameField;

    @FindBy(xpath = "//span[contains(@id,'Save')]")
    private WebElement saveButton;

    @FindBy(xpath = "//a[contains(@title,'Go To Next Page')]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//div[contains(text(),'Workflow action completed.')]")
    private WebElement successfulLabel;

    @FindBy(xpath = "//span[contains(@id,'Search')][contains(text(),'Search')]")
    private WebElement searchButton;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListMinorGroupResults_listTable')]/tbody//td"
            + "[not(following-sibling::td/img[@alt='Row locked'])]//label)[1]")
    private WebElement firstAvailableMinorGroupNameCheckbox;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListMinorGroupResults_listTable')]/tbody/tr[not(td/img[@alt='Row locked'])]/td/a)[1]")
    private WebElement firstNotLockedMinorGroupName;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListMinorGroupResults_listTable')]/tbody/tr/td/a)[1]")
    private WebElement firstMinorGroupName;

    @FindBy(xpath = "(//td[contains(@class,'EIM_Name')][not(following-sibling::td[contains(@class, 'NumCases')]"
            + "/span[text()='0'])][preceding-sibling::td[contains(@class, 'unlocked')]]/a)[1]")
    private WebElement firstAvailableMinorGroupNameThatHasCaseLinked;

    @FindBy(xpath = "//input[contains(@id,'userName')]")
    private WebElement groupNameField;

    @FindBy(xpath = "//td[contains(@class,'UserNameResults')]/a")
    private WebElement groupNameButton;

    @FindBy(xpath = "(//table[contains(@id,'EIM_ListMinorGroupResults_listTable')]//td[contains(@class, "
            + "'unlockedIcon')]//preceding-sibling::td//label)[1]")
    private WebElement firstAvailableCheckbox;

    @FindBy(xpath = "//a[contains(@title,'Assign Minor Group')]")
    private WebElement assignIcon;

    @FindBy(xpath = "//input[contains(@id,'MinorGroupName')]")
    private WebElement minorGroupNameField;
    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//select[contains(@id,'STATUS_CODE')]")
    private WebElement caseStatusDropDown;

    @FindBy(xpath = "//select[contains(@name,'ORG')]")
    private WebElement caseOrgUnitDropDown;

    @FindBy(xpath = "//input[contains(@id,'SearchAssignedTo')]")
    private WebElement assignedToField;

    @FindBy(xpath = "//select[contains(@name,'RISK')]")
    private WebElement riskDropDown;

    @FindBy(xpath = "//input[contains(@name,'MINORGROUP_NAME')]")
    private WebElement nameSearchField;

    public static AllMinorGroupsPage initAllMinorGroupsPage() {
        return new AllMinorGroupsPage().get();
    }

    public void fillRequiredFields(String minorGroupType) {
        waits.waitForElementVisibility(getHeader());
        String name = utils.getTextWithUniqueTimestamp("test Minor Group");
        nameField.sendKeys(name);
        scenarioDataContainer.putValue("minorGroupName", name);
        utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, minorGroupType);
    }

    public void fillMinorGroupName(String name) {
        minorGroupNameField.sendKeys(name);
    }

    public void clickSave() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isWorkflowActionCompletedLabelPresent() {
        return utils.isElementPresent(successfulLabel);
    }

    public boolean isCorrectStatusPresent(String status) {
        String path = "//a[contains(@id,'MinorGroupKeyWorkflowActions')][contains(text(),'" + status + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectStatus(String status) {
        String path = "//select[contains(@id,'STATUS_CODE')]/option[contains(text(),\'" + status + "\')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void selectFirstAvailableMinorGroup() {
        waits.waitForElementToBeClickableAndClick(firstNotLockedMinorGroupName);
    }

    public void selectFirstMinorGroup() {
        waits.waitForElementToBeClickableAndClick(firstMinorGroupName);
    }

    public void selectFirstAvailableMinorGroupNameThatHasCaseLinked() {
        goToNextPageIfNotLockedMinorGroupWithLinkedCaseIsNotPresent();
        waits.waitForElementToBeClickableAndClick(firstAvailableMinorGroupNameThatHasCaseLinked);
        int counter = 0;
        while (isEntityLockedNotificationPresent() && counter < 5) {
            clickBackButton();
            goToNextPageIfNotLockedMinorGroupWithLinkedCaseIsNotPresent();
            waits.waitForElementToBeClickableAndClick(firstAvailableMinorGroupNameThatHasCaseLinked);
            counter++;
        }
    }

    public void goToNextPageIfNotLockedMinorGroupWithLinkedCaseIsNotPresent() {
        waits.waitForProcessingToFinish(processingTable);
        while (!utils.isElementPresent(firstAvailableMinorGroupNameThatHasCaseLinked)) {
            waits.waitForElementToBeClickableAndClick(nextResultPage);
        }
    }

    public void selectGroupToWhomTheAlertWillBeAssigned(String groupName) {
        String name = "%" + groupName + "%";
        groupNameField.clear();
        groupNameField.sendKeys(name);
        waits.waitForElementToBeClickableAndClick(searchButton);
        waits.waitForElementToBeClickableAndClick(groupNameButton);
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public boolean isCorrectAssignmentPresent(String assignment) {
        String user;
        switch (assignment.toLowerCase()) {
            case "aml_officer":
                user = "ISP AML Officer";
                break;
            case "aml_analyst":
                user = "ISP AML Analyst";
                break;
            case "admin":
                user = "admin lastname";
                break;
            default:
                System.out.println("Action not found");
                user = "error";
                break;
        }
        String path = "//span[@class='pairRight fieldspan_EIM_CreateMinorGroupDetails_AssignedTo_1 '][contains(text(),'"
                + user + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public boolean isAppropriateNotePresent() {
        String path = "//textarea[contains(text(),'" + scenarioDataContainer.getValue("sampleText") + "')]";
        return utils.isElementPresent(By.xpath(path));
    }

    public void selectFirstCheckbox() {
        waits.waitForElementToBeClickableAndClick(firstAvailableCheckbox);
    }

    public void chooseAssignIcon() {
        waits.waitForElementToBeClickableAndClick(assignIcon);
    }

    public void fillAllMinorGroupsFields(List<Map<String, String>> mapList) {
        for (Map<String, String> minorGroupsList : mapList) {
            String field = minorGroupsList.get("field");
            String value = minorGroupsList.get("value");
            if (value != null) {
                switch (field) {
                    case "Type/Sub-Type":
                        waits.waitForElementVisibility(typeSubTypeDropDown);
                        utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, value);
                        break;
                    case "Status":
                        waits.waitForElementVisibility(caseStatusDropDown);
                        utils.chooseValueFromSelectDropdown(caseStatusDropDown, value);
                        break;
                    case "Organization Unit":
                        waits.waitForElementVisibility(caseOrgUnitDropDown);
                        utils.chooseValueFromSelectDropdown(caseOrgUnitDropDown, value);
                        break;
                    case "Assigned to":
                        waits.waitForElementVisibility(assignedToField);
                        assignedToField.clear();
                        assignedToField.sendKeys(value);
                        break;
                    case "Name":
                        waits.waitForElementVisibility(nameSearchField);
                        nameSearchField.clear();
                        nameSearchField.sendKeys(value);
                        break;
                    case "Risk":
                        waits.waitForElementVisibility(riskDropDown);
                        utils.chooseValueFromSelectDropdown(riskDropDown, value);
                        break;
                    default:
                        break;
                }
            }
        }
    }
}