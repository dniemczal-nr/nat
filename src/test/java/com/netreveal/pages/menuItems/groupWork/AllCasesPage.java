package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.AllCases;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.FindBys;

import java.util.List;

public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//select[contains(@name, \"DOMAIN_ID\")]")
    private WebElement typeSubTypeDropdown;

    @FindBy(xpath = "//select[contains(@name, \"ORGUNIT_ID\")]")
    private WebElement organizationUnitDropdown;

    @FindBy(xpath = "//a[contains(@id, \"SearchOtherAttributes\") and img[contains(@src, \"plus\")]]")
    private WebElement revealSuppAttrButton;

    @FindBy(xpath = "//input[@name=\"CREATION_TIMESTAMP_FROM\"]")
    private WebElement createdBetweenFromTextbox;

    @FindBy(xpath = "//input[@name = \"CASE_IDENTIFIER\"]")
    private WebElement caseIdentifierTextbox;

    @FindBy(xpath = "//input[contains(@id, \"CaseName\")][contains(@id,\"SearchCase\")]")
    private WebElement caseNameTextbox;

    @FindBy(xpath = "//tr[1]/td[contains(@class,\"SELECT_CASE\")]/a")
    private WebElement firstMatchingCaseIdentifierToLinkAlert;

    @FindBy(xpath = "//select[contains(@name,\"STATUS_ID\")]")
    private WebElement statusDropDown;

    @FindBy(xpath = "//table[contains(@id,\"interactiveListTable\")]/tbody")
    private WebElement casesTable;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_previous\")]")
    private WebElement previousPage;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_next\")]")
    private WebElement nextPage;

    @FindBy(xpath = "//div[contains(@id,\"interactiveListTable_processing\")]")
    private WebElement processingField;

    @FindBy(xpath = "//span[contains(@id,\"EIM_ListCaseSearchResults_1EIM__CasesList_AddNotes_Popoup\")]")
    private WebElement addNoteButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_ListCaseSearchResults_1EIM_SendEmailLinkingCases\")]")
    private WebElement sendEmailButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_ListCaseSearchResults_1EIM_SendNotificationLinkCases\")]")
    private WebElement sendNotificationButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_ListCaseSearchResults_1EIM_MyCasesbtnLinkNewTask\")]")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14EIM_Toolbar_Item_1683_button50\")]")
    private WebElement myCasesButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14EIM_Toolbar_Item_1684_button20\")]")
    private WebElement createNewCaseButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14EIM_Toolbar_Item_1685_button70\")]")
    private WebElement myTasksButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14EIM_Toolbar_Item_1686_button30\")]")
    private WebElement createNewAlertButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14EIM_Toolbar_Item_1688_button60\")]")
    private WebElement myAlertsButtonToolbar;

    @FindBy(xpath = "//span[contains(@id,\"EIM_buttonSection_14EIM_Toolbar_Item_1690_button80\")]")
    private WebElement myNotificationsButtonToolbar;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_next\")][contains(@class,\"disabled\")]")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//a[contains(@id,\"interactiveListTable_previous\")][contains(@class,\"disabled\")]")
    private WebElement previousPageDisabled;

    @FindBy(xpath = "//input[contains(@class, \"ui-widget\") and contains(@title, \"Organization Unit\")]")
    private WebElement orgUnitTextField;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"+/- Columns\"]")
    private WebElement showHideColumnsButton;

    @FindBy(xpath = "//a[contains(@id, \"interactiveListTable\")]/span[text()=\"Organization Unit\"]")
    private WebElement orgUnitButtonOnShowHideColumnsList;

    @FindBy(xpath = "//tr[1]/td[contains(@class,'CASE_NAME')]/a")
    private WebElement firstCaseNameInCasesTable;

    @FindBys(@FindBy(xpath = "//td[contains(@class,'ORG_UNIT')]"))
    private List<WebElement> orgUnitValuesInCasesTable;

    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

    public void clickSearch() {
        searchButton.click();
    }

    public void fillAllCasesFields(AllCases allCases) {
        waits.waitForElementVisibility(caseIdentifierTextbox);
        if (utils.isElementPresent(revealSuppAttrButton)) {
            revealSuppAttrButton.click();
        }
        utils.fillTextField(caseNameTextbox, allCases.getCaseName());
        utils.fillTextField(caseIdentifierTextbox, allCases.getCaseIdentifier());
        utils.selectElementByVisibleText(typeSubTypeDropdown, allCases.getTypeSubType());
        utils.fillTextField(createdBetweenFromTextbox, allCases.getCreatedBetweenFrom());
        utils.selectElementByVisibleText(statusDropDown, allCases.getStatus());
        utils.selectElementByVisibleText(organizationUnitDropdown, allCases.getOrgUnit());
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
                waitForProcessingToFinish();
                tableRows = casesTable.findElements(By.xpath(".//tr"));
                i = 0;
            }
        }
    }

    public void openUnlockedCaseFromAllCasesScreen() {
        waitForProcessingToFinish();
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

    private void waitForProcessingToFinish() {
        try {
            waits.waitForElementVisibility(processingField, 15);
            waits.waitForElementInvisibility(processingField);
        } catch (Exception ignored) {
        }
    }

    public void goToCreateNewCase() {
        waits.waitForElementToBeClickableAndClick(createNewCaseButtonToolbar);
    }

    public boolean isAnyCaseDisplayed() {
        waitForProcessingToFinish();
        waits.waitForElementVisibility(casesTable);
        return utils.isElementPresent(By.xpath("//tr[1]/td[contains(@class, \"CASE_NAME\")]/a"));
    }

    public void chooseElementFromOrgUnit(String value) {
        utils.selectElementByVisibleText(organizationUnitDropdown, value);
    }

    public int getNumberOfElementsFromOrgUnitDropdown() {
        return utils.getNumberOfDropdownElements(organizationUnitDropdown);
    }

    public void locateOrgUnitDropdown() {
        if (utils.isElementPresent(revealSuppAttrButton)) {
            revealSuppAttrButton.click();
        }
        waits.waitForElementToBeClickable(organizationUnitDropdown);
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

    public List<String> getTypeSubtypeOptions() {
        if (utils.isElementPresent(revealSuppAttrButton)) {
            revealSuppAttrButton.click();
        }
        return utils.getDropdownOptionsAsStrings(typeSubTypeDropdown, (option) -> !option.isEmpty());
    }

    public List<String> getOrganizationUnitDropdownOptions() {
        if (utils.isElementPresent(revealSuppAttrButton)) {
            revealSuppAttrButton.click();
        }
        return utils.getDropdownOptionsAsStrings(organizationUnitDropdown, (option) -> !option.isEmpty());
    }
}