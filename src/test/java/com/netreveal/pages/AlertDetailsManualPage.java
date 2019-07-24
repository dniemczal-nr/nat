package com.netreveal.pages;

import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.Map;

public class AlertDetailsManualPage extends CommonNetRevealPage<AlertDetailsManualPage> {
    public static AlertDetailsManualPage initAlertDetailsManualPage() {
        return new AlertDetailsManualPage().get();
    }

    @FindBy(xpath = "//div[@class='success' and contains(text(),'CFG-20009')"
            + " and contains(text(), 'Workflow action completed')]")
    private WebElement successLabel;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AlertIdentifier_RO_v32')]")
    private WebElement alertId;

    @FindBy(id = "AML__ManualAlertDetails_v32__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__Status_RO_v32')]")
    private WebElement alertStatus;

    @FindBy(xpath = "//*[@id=\"AML__PeopleAndDates_RO_v32\"]")
    private WebElement peopleAndDateSubsectionExpander;

    @FindBy(xpath = "//span[contains(@class, 'pairRight fieldspan_AML__AssignedTo_RO_v32 ')]")
    private WebElement alertAssignee;

    @FindBy(xpath = "//*[@id=\"AML__iAlertDetails_ManualAlert_FlagsAndTypes\"]")
    private WebElement flagsAndTypesSubsectionExpander;

    @FindBy(xpath = "//*[@id=\"F_AML_Case_Flags\"]")
    private WebElement caseFlagsSubsectionsExpander;


    public boolean verifyAlertCreatedSuccessfully() {
        return alertId.getText().startsWith("A") && successLabel.isDisplayed();
    }

    public boolean isOrgUnitOptionPresent(String option) {
        Select orgUnitDropDown = new Select(organizationUnitDropDown);
        try {
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public boolean verifyAlertProperties(Map<String, String> map) {
        this.expandAlertDetailsSubsections();
        waits.waitForElementVisibility(alertAssignee);

        return alertStatus.getText().equals(map.get("status"))
                && alertAssignee.getText().equals(map.get("assignedTo"));
        //todo: lw0: refactor this mechanism
    }

    private void expandAlertDetailsSubsections() {
        waits.waitForElementVisibility(peopleAndDateSubsectionExpander);
        peopleAndDateSubsectionExpander.click();
        waits.waitForElementVisibility(flagsAndTypesSubsectionExpander);
        flagsAndTypesSubsectionExpander.click();
        waits.waitForElementVisibility(caseFlagsSubsectionsExpander);
        caseFlagsSubsectionsExpander.click();
    }
}
