package com.netreveal.pages.menuItems.MyWork.MyCases;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.MyCases;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
//import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class MyCasesPage extends CommonNetRevealPage<MyCasesPage> {
    public static MyCasesPage initMyCasesPage() {
        return new MyCasesPage().get();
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

    @FindBy(id = "EIM_CaseFilter__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(id = "Rechercher_spanicon")
    private WebElement rechercherButton;

    @FindBy(id = "Search_spanicon")
    private WebElement searchButton;

    @FindBy(xpath = "//a[@class=\"minMaxButton\"]")
    private WebElement minMaxButton;

    @FindBy(id = "EIM_CaseFilter__EIM_SearchMyCaseCreatedOn__FROM")
    private WebElement createdBetweenFrom;

    @FindBy(id = "EIM_CaseFilter_ISP__EIM_SearchCaseIncludeName")
    private WebElement caseName;

    @FindBy(xpath = "//*[@id=\"back\"]/img")
    private WebElement backButton;

    @FindBy(id = "AML_CaseDetails_v32tab")
    private WebElement caseDetails;

    public Boolean checkOpenForColumn(String name) {
        return ageInDaysColumn.getText().equals(name);
    }

    public void clickSearch() {
        if (utils.isElementPresent(searchButton)) {
            searchButton.click();
        } else {
            rechercherButton.click();
        }
    }

    public void selectDescriptionToBeVisible() {
        plusMinusColumns.click();
        if (!(descriptionCheckbox.isSelected())) {
            descriptionCheckbox.click();
        }
        background.click();
        waits.waitForElementInvisibility(descriptionCheckbox);
        waits.waitForElementVisibility(descriptionLabel);
    }

    public void selectDescriptionToBeInvisible() {
        plusMinusColumns.click();
        if (descriptionCheckbox.isSelected()) {
            descriptionCheckbox.click();
        }
        background.click();
        waits.waitForElementInvisibility(descriptionCheckbox);
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void openAlertFromListWithRow(String row) {
        String path = "(//td[contains(concat(' ',normalize-space(@class),' '),'CASE_NAME')]/a[" + row + "])";
        waits.waitForElementVisibility(By.xpath(path));
        driver.findElement(By.xpath(path)).click();
    }

    public void fillMyAlertsFields(MyCases myCases) {
        waits.waitForElementVisibility(createdBetweenFrom);
        createdBetweenFrom.sendKeys(myCases.getCreateBetweenFrom());
    }

    public boolean isDescriptionVisible() {
        return utils.isElementPresent(descriptionLabel);
    }


    public void fillMyCasesFields(MyCases myCases) {
        waits.waitForElementVisibility(caseName);
        caseName.sendKeys(myCases.getName());
        searchButton.click();
    }

    public void openCaseInStatus(String status) {
        String path = "(//tr/td[contains(text(),'" + status + "')]/preceding-sibling::"
                + "td[contains(concat(' ',normalize-space(@class),' '),'CASE_NAME')]/a)[1]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }
}
