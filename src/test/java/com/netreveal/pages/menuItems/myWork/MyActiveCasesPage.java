package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.MyCases;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.FindBys;

import java.util.List;

public class MyActiveCasesPage extends CommonNetRevealPage<MyActiveCasesPage> {
    @FindBy(xpath = "//a[contains(@id, \"CaseDetails\")]")
    private WebElement caseDetailsSection;

    @FindBy(xpath = "//input[@name=\"CASE_IDENTIFIER\"]")
    private WebElement caseIdTextBox;

    @FindBy(xpath = "//select[@name=\"NAME\"]")
    private WebElement caseNameTextBox;

    @FindBy(xpath = "//table[contains(@id,\"interactiveListTable\")]/tbody")
    private WebElement casesTable;

    @FindBy(xpath = "//input[@name=\"CREATION_TIMESTAMP_FROM\"]")
    private WebElement createdBetweenFrom;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'CASE_NAME')]/a")
    private WebElement firstCaseNameInCasesTable;

    @FindBy(xpath = "//a[contains(@id, \"LinkedTo\")]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//a[@class=\"minMaxButton\" and @title=\"Maximise\"]")
    private WebElement maximiseButton;

    @FindBy(xpath = "//a[@class='minMaxButton' and @title='Minimise']")
    private WebElement minimiseButton;

    @FindBy(xpath = "//input[contains(@id, 'MyCases_CASEID')]")
    private WebElement myCasesCaseIdFilter;

    @FindBy(xpath = "//input[contains(@id, 'MyCases_NAME')]")
    private WebElement myCasesCaseNameFilter;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_next\")]")
    private WebElement nextPage;

    @FindBy(xpath = "//a[contains(@class, \"next ui-state-disabled\")]")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//select[@name=\"ORGUNIT_ID\" and contains(@id, \"ORGUNIT_ID\")]")
    private WebElement orgUnitDropdown;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBys(@FindBy(xpath = "//td[contains(@class,'ORG_UNIT')]"))
    private List<WebElement> orgUnitValuesInCasesTable;

    @FindBy(xpath = "//select[contains(@id, \"ORGUNIT_ID\")]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_previous\")]")
    private WebElement previousPage;

    @FindBy(xpath = "//div[contains(@id, 'processing')]")
    private WebElement processing;

    @FindBy(xpath = "//div[contains(@id,\"interactiveListTable_processing\")]")
    private WebElement processingField;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//div[contains(@id,\"outerSection\")][contains(@id,\"CaseFilter\")]")
    private WebElement searchMyCasesSection;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//select[@name=\"STATUS_ID\"]")
    private WebElement statusDropDown;

    @FindBy(xpath = "//select[contains(@id, \"DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDown;

    public static MyActiveCasesPage initMyActiveCasesPage() {
        return new MyActiveCasesPage().get();
    }

    public void fillSearchMyCasesFields(MyCases myCases) {
        utils.maximiseSection(searchMyCasesSection);
        openCaseDetailsSection();
        openLinkedToSection();
        waits.waitForElementVisibility(typeSubTypeDropDown);
        utils.selectElementByVisibleText(typeSubTypeDropDown, myCases.getTypeSubType());
        utils.fillTextField(createdBetweenFrom, myCases.getCreatedBetweenFrom());
        utils.selectElementByVisibleText(statusDropDown, myCases.getStatus());
        utils.fillTextField(caseIdTextBox, myCases.getCaseId());
        utils.fillTextField(caseNameTextBox, myCases.getCaseName());
        searchButton.click();
    }

    private void openLinkedToSection() {
        waits.waitForElementVisibility(By.xpath("//a[contains(@id, 'Linked')]//img"));
        if (utils.isElementPresent(By.xpath("//a[contains(@id, 'Linked')]//img[contains(@src, 'plus')]"))) {
            linkedToLabel.click();
        }
    }

    private void openCaseDetailsSection() {
        waits.waitForElementVisibility(By.xpath("//a[contains(@id, 'CaseDetails')]//img"));
        if (utils.isElementPresent(By.xpath("//a[contains(@id, 'CaseDetails')]//img[contains(@src, 'plus')]"))) {
            caseDetailsSection.click();
        }
    }

    public void openCaseByIdentifier(String caseId) {
        utils.waitForTableProcessingToFinish();
        waits.waitForElementVisibility(myCasesCaseIdFilter);
        myCasesCaseIdFilter.clear();
        myCasesCaseIdFilter.sendKeys(caseId);
        utils.waitForTableProcessingToFinish();
        waits.waitForElementToBeClickableAndClick(casesTable.findElement(By.xpath(".//tr[1]//td[3]/a")));
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(orgUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(orgUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        //workaround (minMaxButtons labels reverted):
        //if (utils.isElementPresent(maximiseButton)) {
        //    maximiseButton.click();
        //}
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

    private boolean doCasesOnCurrentPageContainGivenOrgUnit(String orgUnit) {
        return orgUnitValuesInCasesTable.stream().map(WebElement::getText)
                .allMatch(currentOrgUnit -> currentOrgUnit.contains(orgUnit));
    }

    public boolean doAllCasesContainGivenOrgUnit(String orgUnit) {
        boolean orgUnitsMatch = false;
        waits.waitForElementVisibility(casesTable);
        utils.waitForTableProcessingToFinish();
        while (utils.isElementPresent(firstCaseNameInCasesTable)) {
            if (!doCasesOnCurrentPageContainGivenOrgUnit(orgUnit)) {
                break;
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

    private boolean isCaseUnlocked(WebElement row) {
        return row.findElements(By.xpath(".//td[2]//img")).isEmpty();
    }

    private void findUnlockedCase() {
        List<WebElement> tableRows = casesTable.findElements(By.xpath(".//tr"));
        for (int i = 0; i < tableRows.size(); i++) {
            if (isCaseUnlocked(tableRows.get(i))) {
                tableRows.get(i).findElement(By.xpath(".//td[3]/a")).click();
                break;
            }
            if (i == tableRows.size() - 1) {
                nextPage.click();
                utils.waitForTableProcessingToFinish();
                tableRows = casesTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void openUnlockedCaseFromMyCasesScreen() {
        utils.waitForTableProcessingToFinish();
        boolean found = false;
        while (!found) {
            findUnlockedCase();
            waits.waitForElementVisibility(By.xpath("//h1[contains(text(), \"EIM:\")]"));
            if (utils.isElementPresent(By.xpath("//div[@class='warning']"))) {
                driver.findElement(By.xpath("//img[contains(@src, \"back.png\")]")).click();
            } else {
                found = true;
            }
        }
    }

    public List<String> getTypeSubtypeOptions() {
        utils.maximiseSection(searchMyCasesSection);
        return utils.getDropdownOptionsAsStrings(typeSubTypeDropDown, (option) -> !option.isEmpty());
    }
}