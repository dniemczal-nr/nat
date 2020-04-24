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

    private final String actionListXpath = "(//form[contains("
            + "@name,\'KeyAction\')]//a)[1]";
    @FindBy(xpath = actionListXpath)
    private WebElement firstKeyAction;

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

    public void performKeyAction(String keyActionName) {
        String xpath = "//form[contains(@name,\'KeyAction\')]//a[contains(.,\'" + keyActionName + "\')]";
        String xpathFirst = "(//form[contains(@name,\'KeyAction\')]//a)[1]";
        waits.waitForElementToBeClickable(firstKeyAction);
        new Actions(driver).pause(3000)
                .moveToElement(driver.findElement(By.xpath(xpathFirst)))
                .pause(3000)
                .moveToElement(driver.findElement(By.xpath(xpath)))
                .click(driver.findElement(By.xpath(xpath)))
                .build()
                .perform();
    }

    public void iOpenSavedAlertDetailsFromList() throws Exception {
        By xpath = By.xpath("//td[contains(concat(' ',normalize-space(@class),' '),'ALERT_IDENTIFIER')]"
                + "/a[contains(text(), '" + scenarioDataContainer.getValue(alertId) + "')]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }
}
