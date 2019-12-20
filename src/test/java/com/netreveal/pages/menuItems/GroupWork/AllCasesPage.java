package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllCases;
import com.netreveal.support.CreateCase;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {
    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//select[contains(@name, \"DOMAIN_ID\")]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//select[contains(@name, \"ORGUNIT_ID\")]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//select[contains(@name, \"ORGANIZATION_UNIT\")]")
    private WebElement createCaseOrganizationUnitDropDown;

    @FindBy(id = "EIM_CreateCase_1__EIM_NameCreateCase")
    private WebElement createCaseName;

    @FindBy(id = "EIM_CreateCase_1__EIM_DescriptionCreateCase")
    private WebElement createCaseDescription;

    @FindBy(xpath = "//a[contains(@id, \"EIM_SearchCase_1__EIM_SearchOtherAttributes\")]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCreatedDate__FROM")
    private WebElement createdBetweenFromTextbox;

    @FindBy(xpath = "//textarea[contains(@id, \"EIM_SearchCase_1__EIM_SearchCaseIdentifier\")]")
    private WebElement caseIdentifierTextbox;

    @FindBy(xpath = "//select[contains(@id,\"EIM_SearchCase_1__STATUS_ID\")]")
    private WebElement statusDropDown;

    @FindBy(xpath = "//table[contains(@id,\"EIM_ListCaseSearchResults_1_interactiveListTable\")]/tbody")
    private WebElement casesTable;

    @FindBy(xpath = "//a[contains(@id,\"EIM_ListCaseSearchResults_1_interactiveListTable_previous\")]")
    private WebElement previousPage;

    @FindBy(xpath = "//a[contains(@id,\"EIM_ListCaseSearchResults_1_interactiveListTable_next\")]")
    private WebElement nextPage;

    @FindBy(id = "EIM_ListCaseSearchResults_1_interactiveListTable_processing")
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

    @FindBy(xpath = "//a[@class = \"fg-button ui-button ui-state-default next ui-state-disabled\"]")
    private WebElement nextPageDisabled;

    @FindBy(xpath = "//a[@class = \"fg-button ui-button ui-state-default previous ui-state-disabled\"]")
    private WebElement previousPageDisabled;

    @FindBy(id = "AML__CreateCaseStep2_v32__AML__DueDate_Edit_v32")
    private WebElement createCaseReason;

    @FindBy(id = "Save_spanicon")
    private WebElement saveButton;

    @FindBy(id = "Continue_spanicon")
    private WebElement continueButton;

    public void clickSearch() {
        searchButton.click();
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void fillAllCasesFields(AllCases allCases) {
        waits.waitForElementToBeClickableAndClick(supplementaryAttributesLabel);
        waits.waitForElementVisibility(typeSubTypeDropDown);
        selectElementByVisibleText(typeSubTypeDropDown, allCases.getTypeSubType());
        allCases.fillTextField(createdBetweenFromTextbox, allCases.getCreatedBetweenFrom());
        selectElementByVisibleText(statusDropDown, allCases.getStatus());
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

    public void fillCreateNewCaseFields(CreateCase createCase) {
        waits.waitForElementVisibility(typeSubTypeDropDown);
        selectElementByVisibleText(createCaseOrganizationUnitDropDown, createCase.getOrgUnit());
        selectElementByVisibleText(typeSubTypeDropDown, createCase.getTypeSubType());
        createCase.fillTextField(createCaseName, createCase.getName() + (System.currentTimeMillis()));
        createCase.fillTextField(createCaseDescription, createCase.getDescription());
        continueButton.click();
        waits.waitForElementVisibility(createCaseReason);
        saveButton.click();
    }
}