package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllAlerts;
import com.netreveal.support.SimpleSupport;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class AllAlertsPage extends CommonNetRevealPage<AllAlertsPage> {

    public static AllAlertsPage initAllAlertsPage() {
        return new AllAlertsPage().get();
    }

    private static final String sTableXpath = "//table[@id=\"EIM_AlertsSearchResults_interactiveListTable\"]//tbody";

    @FindBy(id = "main-content")
    private WebElement header;

    @FindBy(id = "screenId")
    private WebElement footer;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable")
    private WebElement alertsSearchResultsTable;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_processing")
    private WebElement alertSearchResultsTableProcessing;

    @FindBy(id = "EIM_AlertsSearch__DOMAIN_ID")
    private WebElement typeSubTypeDropDown;

    @FindBy(id = "EIM_AlertsSearch__SOURCE_SYSTEM")
    private WebElement alertSourceDropDown;

    @FindBy(id = "EIM_AlertsSearch__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "EIM_AlertsSearch__EIM_SMAlertScenario")
    private WebElement scenarioTextbox;

    @FindBy(id = "EIM__AllAlerts_SupplementaryAttributes")
    private WebElement supplementaryAttributesLabel;

    @FindBy(id = "EIM_buttonSection_14_context_alertEIM_Toolbar_Item_ContextSwitch_Alert0_dd_icon")
    private WebElement viewDropDown;

    @FindBy(xpath = "//*[@id=\"EIM_buttonSection_14_context_alertEIM_ContextSwitch_Alert_GenEIM_Toolbar_Item_"
            + "ContextSwitch_Alert1_spanicon\"]")
    private WebElement genericViewLabel;

    @FindBy(id = "EIM_AlertsSearch__EIM_SearchAlertCreatedBetween__FROM")
    private WebElement createdBetweenFromTextbox;

    @FindBy(id = "EIM_AlertsSearch__ACTIVE_FLAG")
    private WebElement activeInactiveDropDown;

    @FindBy(id = "EIM_AlertsSearch__STATUS_ID")
    private WebElement statusDropDown;

    @FindBy(xpath = sTableXpath)
    private WebElement table;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_next")
    private WebElement nextPage;

    @FindBy(id = "EIM_AlertsSearchResults_interactiveListTable_processing")
    private WebElement processingField;

    public void clickSearch() {
        searchButton.click();
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(alertSearchResultsTableProcessing);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

    private void selectElementByVisibleText(WebElement elementDropdown, String value) {
        Select dropdown = new Select(elementDropdown);
        dropdown.selectByVisibleText(value);
    }

    public void fillAllAlertsFields(AllAlerts allAlerts) {
        viewDropDown.click();
        genericViewLabel.click();
        supplementaryAttributesLabel.click();
        selectElementByVisibleText(typeSubTypeDropDown, allAlerts.getTypeSubType());
        selectElementByVisibleText(alertSourceDropDown, allAlerts.getAlertSource());
        allAlerts.fillTextField(createdBetweenFromTextbox, allAlerts.getCreatedBetweenFrom());
        selectElementByVisibleText(activeInactiveDropDown, allAlerts.getActiveInactive());
        selectElementByVisibleText(statusDropDown, allAlerts.getStatus());
    }

    private void waitForProcessingToFinish() {
        try {
            waits.waitForElementVisibility(processingField);
            waits.waitForElementInvisibility(processingField);
        } catch (Exception ignored) {
        }
    }

    private void findUnlockedAlert() {
        List<WebElement> tableRowsList = table.findElements(By.tagName("tr"));
        int rowNum = 1;
        int maxRowNum = table.findElements(By.xpath(sTableXpath + "//tr")).size();
        boolean rowWithLockedAlertFound = true;

        while (rowWithLockedAlertFound) {
            for (WebElement tableRow : tableRowsList) {
                if (rowNum > maxRowNum) {
                    nextPage.click();
                    waits.waitForElementVisibility(processingField);
                    waitForProcessingToFinish();
                    rowNum = 1;
                } else {
                    if (utils.isElementPresent(By.xpath("(" + sTableXpath + "//td[2]/img)[" + rowNum + "]"))) {
                        rowNum++;
                    } else {
                        WebElement alertLink = driver.findElement(By.xpath("(" + sTableXpath + "//td[3]/a)["
                                + rowNum + "]"));
                        alertLink.click();
                        rowWithLockedAlertFound = false;
                        break;
                    }
                }
            }
        }
    }

    public void openUnlockedAlertFromAllAlertsScreen() {
        if (utils.isElementPresent(processingField)) {
            waitForProcessingToFinish();
            findUnlockedAlert();
        }
    }
}