package com.netreveal.pages.menuItems.MyWork.MyAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.MyCases;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class MyAlertsPage extends CommonNetRevealPage<MyAlertsPage> {
    public static MyAlertsPage initMyAlertsPage() {
        return new MyAlertsPage().get();
    }

    @FindBy(xpath = "//th[@class=\"AGE_IN_DAYS sorting ui-state-default\"]/div[@class=\"DataTables_sort_wrapper\"]")
    private WebElement ageInDaysColumn;

    @FindBy(xpath = "//span[text()=\"+/- Columns\"]")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//span[text()=\"Description\"]/preceding-sibling::input")
    private WebElement descriptionCheckbox;

    @FindBy(xpath = "//div[@class=\"DTTT_collection_background\"]")
    private WebElement background;

    @FindBy(xpath = "//div[text()=\"Description\"]")
    private WebElement descriptionLabel;

    @FindBy(id = "EIM_MyAlertsSearch__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(xpath = "//a[@class=\"minMaxButton\"]")
    private WebElement minMaxButton;

    @FindBy(id = "EIM_MyAlertsSearch__EIM_SearchMyAlertCreatedBetween__FROM")
    private WebElement createdBetweenFrom;

    public Boolean checkOpenForColumn(String name) {
        return ageInDaysColumn.getText().equals(name);
    }

    public void clickSearch() {
        if (utils.isElementPresent(By.id("Search"))) {
            searchButton.click();
        } else {
            rechercherButton.click();
        }
    }

    public void selectDescriptionToBeVisible() {
        waits.waitForElementToBeClickable(plusMinusColumns);
        try {
            plusMinusColumns.click();
            waits.waitForElementToBeClickable(descriptionCheckbox);
            if (!(descriptionCheckbox.isSelected())) {
                descriptionCheckbox.click();
            }
        } catch (Exception e) {
            plusMinusColumns.click();
            System.out.println("Could not find Description Checkbox");
        }
        waits.waitForElementToBeClickable(background);
        background.click();
        waits.waitForElementInvisibility(descriptionCheckbox);
        waits.waitForElementVisibility(descriptionLabel);
    }

    public void selectDescriptionToBeInvisible() {
        waits.waitForElementToBeClickable(plusMinusColumns);
        try {
            plusMinusColumns.click();
            waits.waitForElementToBeClickable(descriptionCheckbox);
            if (descriptionCheckbox.isSelected()) {
                descriptionCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find Description Checkbox");
        }
        waits.waitForElementToBeClickable(background);
        background.click();
        waits.waitForElementInvisibility(descriptionCheckbox);
    }

    public boolean isOrgUnitOptionPresent(String option) {
        Select orgUnitDropDown = new Select(organizationUnitDropDown);
        try {
            if (!organizationUnitDropDown.isDisplayed()) {
                minMaxButton.click();
            }
            waits.waitForElementToBeClickable(organizationUnitDropDown);
            orgUnitDropDown.selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void openAlertFromListWithRow(String row) {
        String path = "(//td[@class=\" ALERT_IDENTIFIER\"]/a)[" + row + "]";
        waits.waitForElementVisibility(By.xpath(path));
        WebElement firstAlert = driver.findElement(By.xpath(path));
        firstAlert.click();
    }

    public void fillMyAlertsFields(MyCases myAlerts) {
        waits.waitForElementVisibility(createdBetweenFrom);
        createdBetweenFrom.sendKeys(myAlerts.getCreateBetweenFrom());
    }

    public boolean isDescriptionVisible() {
        return utils.isElementPresent(By.xpath("//div[text()=\"Description\"]"));
    }
}