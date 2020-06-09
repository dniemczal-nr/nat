package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.FindBys;

import java.util.List;

public class AlertingSubjectsPage extends CommonNetRevealPage<AlertingSubjectsPage> {

    @FindBy(xpath = "//table[contains(@id, \"interactiveListTable\")]")
    private WebElement alertingSubjectsTable;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable_next\")]")
    private WebElement nextPageButton;

    @FindBy(xpath = "//a[contains(@class, \"next ui-state-disabled\")]")
    private WebElement nextPageButtonDisabled;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'SUBJECT_NAME')]/a")
    private WebElement firstSubjectNameInAlertingSubjectsTable;

    @FindBys(@FindBy(xpath = "//td[contains(@class,'ORGANIZATION_UNIT')]"))
    private List<WebElement> orgUnitValuesInAlertingSubjectsTable;

    public static AlertingSubjectsPage initAlertingSubjectsPage() {
        return new AlertingSubjectsPage().get();
    }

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

    private boolean doAlertingSubjectsOnCurrentPageContainGivenOrgUnit(String orgUnit) {
        return orgUnitValuesInAlertingSubjectsTable.stream().map(WebElement::getText)
                .allMatch(currentOrgUnit -> currentOrgUnit.contains(orgUnit));
    }

    public boolean doAllAlertingSubjectsContainGivenOrgUnit(String orgUnit) {
        boolean orgUnitsMatch = false;
        waits.waitForElementVisibility(alertingSubjectsTable);
        utils.waitForTableProcessingToFinish();
        while (utils.isElementPresent(firstSubjectNameInAlertingSubjectsTable)) {
            if (!doAlertingSubjectsOnCurrentPageContainGivenOrgUnit(orgUnit)) {
                break;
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
