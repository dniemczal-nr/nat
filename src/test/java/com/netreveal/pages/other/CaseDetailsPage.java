package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.Arrays;
import java.util.List;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;

public class CaseDetailsPage extends CommonNetRevealPage<CaseDetailsPage> {
    public static CaseDetailsPage initCaseDetailsPage() {
        return new CaseDetailsPage().get();
    }

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "AML_CaseDetails_v32__AML__CaseDescription_SpellCheck_Edit_v32")
    private WebElement description;

    @FindBy(id = "AML_CaseDetails_v32__DOM_REP_REASON_CODE_PARENT")
    private WebElement caseCategory;

    @FindBy(id = "AML_CaseDetails_v32__AML__DueDate_Edit_v32")
    private WebElement dueDate;

    @FindBy(id = "AML_CaseDetails_v32__ORGANIZATION_UNIT")
    private WebElement orgUnit;

    @FindBy(id = "AML_CaseDetails_v32__DOM_REP_REASON_CODE")
    private WebElement subCategory;

    @FindBy(id = "AML_CaseDetails_v32__AML__CaseAlternativeIdentifier_Edit_v32")
    private WebElement alternativeIdentifier;

    @FindBy(xpath = "//a[@id = 'WLM_BatchAlert_Actions_EimInt_v47tab' or @id = 'EIM_CaseKeyActiontab']")
    private WebElement keyActionsTab;

    @FindBy(xpath = "(//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlertFromList;

    @FindBy(xpath = "//img[@alt = 'Audit history']")
    private WebElement auditButton;

    @FindBy(xpath = "//span[text() = 'Case Details']")
    private WebElement caseDetails;

    @FindBy(xpath = "//span[contains(@class, 'AssignedTo')]/span")
    private WebElement assignedToValue;

    @FindBy(xpath = "//a[contains(@id, 'CaseManagement')]")
    private WebElement caseManagementSectionExpander;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AXA_GC_WLMTypeSubTypeCode')]/span")
    private WebElement typeSubTypeValueField;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean isAccessToCaseActionsForbidden() {
        String actionButtons = "//form[@name=\"EIM_CaseKeyActionForm\"]"
                + "//div[@class=\"collapsibleButtons full\"]/a";
        String disabledActions = "//div[@class=\"collapsibleButtons full\"]"
                + "/a[@class=\"disabledButton textbutton left\"]";
        return driver.findElements(By.xpath(actionButtons)).size()
                == driver.findElements(By.xpath(disabledActions)).size();
    }

    public boolean isAccessToCaseModificationForbidden() {
        List<WebElement> list = Arrays.asList(description, caseCategory, dueDate, orgUnit, subCategory,
                alternativeIdentifier);
        for (WebElement element : list) {
            if (element.isEnabled()) {
                return false;
            }
        }
        return true;
    }

    public String getStatusOfCase() {
        waits.waitForElementVisibility(keyActionsTab);
        String[] splitSectionName = keyActionsTab.getText().split(": ");
        return splitSectionName[0];
    }

    public void iOpenAlertDetailsForFirstAlertFromList() {
        waits.waitForElementToBeClickableAndClick(firstAlertFromList);
    }

    public void iOpenSavedAlertDetailsFromList() throws Exception {
        By xpath = By.xpath("//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]"
                + "/a[contains(text(), '" + scenarioDataContainer.getValue(alertId) + "')]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void hoverMouseOverAvailableKeyActionsArea() {
        By xpath = By.xpath("//div[contains(@id, 'CaseKeyAction')]//div[@class = 'collapsibleButtonsOuter']");

        WebElement element = driver.findElement(xpath);
        Actions action = new Actions(driver);
        action.moveToElement(element).perform();
    }

    public void clickKeyActionButton(String buttonName) {
        String actionButtonsXpath = "//span[text() = '" + buttonName + "']";
        waits.waitForElementToBeClickableAndClick(By.xpath(actionButtonsXpath));
    }

    public void clickAuditButton() {
        waits.waitForElementToBeClickableAndClick(auditButton);
    }

    public void clickCaseDetailsButton() {
        waits.waitForElementToBeClickableAndClick(caseDetails);
    }

    public void goToTab(String tabName) {
        By xpath = By.xpath("//a[text() = '" + tabName + "']");
        waits.waitForElementToBeClickableAndClick(driver.findElement(xpath));
    }

    public String getAssignedUsername() {
        waits.waitForElementVisibility(assignedToValue);
        return assignedToValue.getText();
    }

    public void expandCaseManagementTab() {
        if (caseManagementSectionExpander.getAttribute("class").contains("collapsed")) {
            waits.waitForElementToBeClickableAndClick(caseManagementSectionExpander);
        }
    }

    public boolean isFieldPresent(String option) {
        try {
            String xpath = "//span[contains(@class, '" + option + "']";
            utils.isElementPresent(By.xpath(xpath));
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void navigateToTab(String tabName) {
        String path = "//a[contains(@id,'Case')]/span[contains(@id,'" + tabName + "')]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }
    
    public boolean isTypeValueCorrect() {
        String typeSubTypeValue = typeSubTypeValueField.getText();
        return typeSubTypeValue.equals("Sanctions") || typeSubTypeValue.equals("PEP")
                || typeSubTypeValue.equals("Other");
    }
}
