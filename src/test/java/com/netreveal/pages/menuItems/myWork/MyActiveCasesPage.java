package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class MyActiveCasesPage extends CommonNetRevealPage<MyActiveCasesPage> {
    @FindBy(xpath = "//input[contains(@id, 'MyCases_NAME')]")
    private WebElement caseNameInput;

    @FindBy(xpath = "//div[contains(@id, 'processing')]")
    private WebElement processing;

    @FindBy(xpath = "//a[@class=\"minMaxButton\" and @title=\"Maximise\"]")
    private WebElement maximiseButton;

    @FindBy(xpath = "//select[@name=\"ORGUNIT_ID\" and contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//table[contains(@id,\"EIM_MyCases_interactiveListTable\")]/tbody")
    private WebElement casesTable;

    @FindBy(xpath = "//a[contains(@id,\"EIM_MyCases_interactiveListTable_next\")]")
    private WebElement nextPage;

    @FindBy(xpath = "//a[@class = \"fg-button ui-button ui-state-default next ui-state-disabled\"]")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    public static MyActiveCasesPage initMyActiveCasesPage() {
        return new MyActiveCasesPage().get();
    }

    public void openCaseByName(String caseName) {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(caseNameInput);
        caseNameInput.clear();
        caseNameInput.sendKeys(caseName);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.linkText(caseName)));
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        if (utils.isElementPresent(maximiseButton)) {
            maximiseButton.click();
        }
        waits.waitForElementToBeClickable(orgUnitDropdown);
    }

    public void showOrgUnitColumn() {
        if (!utils.isElementPresent(orgUnitTextField)) {
            waits.waitForElementToBeClickableAndClick(showHideColumnsButton);
            waits.waitForElementToBeClickableAndClick(orgUnitButtonOnShowHideColumnsList);
            utils.waitForTableProcessingToFinish();
        }
    }

    public void filterCasesByOrgUnit(String orgUnit) {
        utils.filterSearchResults(orgUnitTextField, orgUnit);
    }

    /**
     * Checks if all cases in the search results table contain an org unit that matches given value
     */
    public boolean doAllCasesContainGivenOrgUnit(String orgUnit) {
        waits.waitForElementVisibility(casesTable);
        boolean orgUnitsMatch = false;
        outerLoop:
        while (utils.isElementPresent(casesTable.findElement(By.xpath("//tr[1]/td[contains(@class,"
                + " \"CASE_NAME\")]/a")))) {
            List<String> orgUnitslist = casesTable.findElements(By.xpath("//td[contains(@class, \"ORG_UNIT\")]"))
                    .stream().map(element -> element.getText()).collect(Collectors.toList());
            for (String element : orgUnitslist) {
                if (!element.contains(orgUnit)) {
                    break outerLoop;
                }
            }
            if (!utils.isElementPresent(nextPageDisabled)) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
            } else {
                orgUnitsMatch = true;
                break;
            }
        }
        return orgUnitsMatch;
    }
}
