package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;

import static com.netreveal.support.ScenarioDataContainer.Property.alertId;

public class CddCaseDetailsPage extends CommonNetRevealPage<CddCaseDetailsPage> {
    public static CddCaseDetailsPage initCddCaseDetailsPage() {
        return new CddCaseDetailsPage().get();
    }

    @FindBy(xpath = "//textarea[contains(@id, 'Description')]")
    private WebElement description;

    @FindBy(xpath = "//input[contains(@id, 'DueDate')]")
    private WebElement dueDate;

    @FindBy(xpath = "//input[contains(@name, 'ORGANIZATION_UNIT')]/preceding-sibling::span")
    private WebElement orgUnit;

    @FindBy(xpath = "//input[contains(@id, 'AlternativeId')]")
    private WebElement alternativeIdentifier;

    @FindBy(xpath = "//a[contains(@id, 'KeyAction')]")
    private WebElement keyActionsTab;

    @FindBy(xpath = "(//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAlertFromList;

    @FindBy(xpath = "//span[text() = 'Audit']")
    private WebElement auditButton;

    @FindBy(xpath = "//div[contains(text(), 'Workflow')]")
    private WebElement statusOfWorkflowAction;

    @FindBy(xpath = "//form[contains(@name, 'Actions')]/div/div")
    private WebElement keyActionsButtonsSections;

    @FindBy(xpath = "//span[contains(@class, 'CaseSummary_Identifier')]//span")
    private WebElement caseIdField;

    @FindBy(xpath = "//span[contains(@class, 'AssignedTo')]/span")
    private WebElement assignedToValue;

    public boolean isAccessToCaseActionsForbidden() {
        String actionButtons = "//form[@name='EIM_CaseKeyActionForm']"
                + "//div[@class='collapsibleButtons full']/a";
        String disabledActions = "//div[@class='collapsibleButtons full']"
                + "/a[@class='disabledButton textbutton left']";
        return driver.findElements(By.xpath(actionButtons)).size()
                == driver.findElements(By.xpath(disabledActions)).size();
    }

    public String getStatusOfCase() {
        waits.waitForElementVisibility(keyActionsTab);
        String[] splitSectionName = keyActionsTab.getText().split(": ");
        return splitSectionName[0];
    }

    public void iOpenAlertDetailsForFirstAlertFromList() {
        By firstRow = By.xpath("//tr[@role = 'row' and @class]");
        waits.waitForElementVisibility(firstRow);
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

    public void clickAuditButton() {
        waits.waitForElementToBeClickableAndClick(auditButton);
    }

    public void clickOnTab(String tabName) {
        By tab = By.xpath("//a[text() = '" + tabName + "']");
        waits.waitForElementVisibility(tab);
        waits.waitForElementToBeClickableAndClick(tab);
    }

    public String getStatusOfWorkflowAction() {
        utils.isElementPresent(statusOfWorkflowAction);
        return statusOfWorkflowAction.getAttribute("class");
    }

    public void clickKeyActionButton(String buttonName) {
        String actionButtonsXpath = "//span[text() = '" + buttonName + "']";
        waits.waitForElementToBeClickableAndClick(By.xpath(actionButtonsXpath));
    }

    public boolean isKeyActionButtonsPresent() {
        return utils.isElementPresent(keyActionsButtonsSections);
    }

    public void saveCaseId() {
        waits.waitForElementToBeClickable(caseIdField);
        scenarioDataContainer.putValue(ScenarioDataContainer.Property.caseId, caseIdField.getText());
    }

    public String getAssignedUsername() {
        waits.waitForElementVisibility(assignedToValue);
        return assignedToValue.getText();
    }

    public List<String> getTabsList() {
        By xpath = By.xpath("//div[@id = 'outerSectionCDD_CaseEntitiesAlerts']/div//li/a");
        List<String> listOfTabs = new ArrayList<>();
        List<WebElement> listOfWebElements = driver.findElements(xpath);
        for (WebElement webElement : listOfWebElements) {
            listOfTabs.add(webElement.getText());
        }
        return listOfTabs;
    }
}
