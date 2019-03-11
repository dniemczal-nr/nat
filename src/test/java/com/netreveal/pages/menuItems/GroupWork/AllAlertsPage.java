package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.AllAlerts;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;

public class AllAlertsPage extends CommonNetRevealPage {

    public static AllAlertsPage initAllAlertsPage() {
        return (AllAlertsPage) new AllAlertsPage().get();
    }

    protected Waits waits = new Waits();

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
        supplementaryAttributesLabel.click();
        selectElementByVisibleText(typeSubTypeDropDown, allAlerts.getTypeSubType());
        selectElementByVisibleText(alertSourceDropDown, allAlerts.getAlertSource());
    }
}
