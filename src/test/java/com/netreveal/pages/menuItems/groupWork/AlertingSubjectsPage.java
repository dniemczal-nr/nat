package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class AlertingSubjectsPage extends CommonNetRevealPage<AlertingSubjectsPage> {

    public static AlertingSubjectsPage initAlertingSubjectsPage() {
        return new AlertingSubjectsPage().get();
    }

    @FindBy(xpath = "//table[contains(@id, \"EIM_AlertingSubjects_interactiveListTable\")]")
    private WebElement alertingSubjectsTable;

    @FindBy(xpath = "//a[contains(@id, \"EIM_AlertingSubjects_interactiveListTable_next\")]")
    private WebElement nextPageButton;

    @FindBy(xpath = "//a[contains(@class, \"fg-button ui-button ui-state-default next ui-state-disabled\")]")
    private WebElement nextPageButtonDisabled;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    public void showOrgUnitColumn() {
        if (!utils.isElementPresent(orgUnitTextField)) {
            waits.waitForElementToBeClickableAndClick(showHideColumnsButton);
            waits.waitForElementToBeClickableAndClick(orgUnitButtonOnShowHideColumnsList);
            utils.waitForTableProcessingToFinish();
        }
    }

    public void filterAlertingSubjectsByOrgUnit(String orgUnit) {
        utils.filterSearchResults(orgUnitTextField, orgUnit);
    }

    /**
     * Checks if all alerting subjects in the search results table contain an org unit that matches given value
     */
    public boolean doAllAlertingSubjectsContainGivenOrgUnit(String orgUnit) {
        waits.waitForElementVisibility(alertingSubjectsTable);
        boolean orgUnitsMatch = false;
        outerLoop:
        while (utils.isElementPresent(alertingSubjectsTable.findElement(By.xpath("//tr[1]/td[contains(@class,"
                + " \"SUBJECT_NAME\")]/a")))) {
            List<String> orgUnitslist = alertingSubjectsTable.findElements(By.xpath("//td[contains(@class,"
                    + " \"ORGANIZATION_UNIT\")]")).stream().map(element -> element.getText())
                    .collect(Collectors.toList());
            for (String element : orgUnitslist) {
                if (!element.contains(orgUnit)) {
                    break outerLoop;
                }
            }
            if (!utils.isElementPresent(nextPageButtonDisabled)) {
                nextPageButton.click();
                utils.waitForTableProcessingToFinish();
            } else {
                orgUnitsMatch = true;
                break;
            }
        }
        return orgUnitsMatch;
    }
}
