package com.netreveal.pages.menuItems.MyWork.MyCases;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.MyCases;
import com.util.valuesMaps.MapsOfAltsOfImg;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

public class MyCasesPage extends CommonNetRevealPage<MyCasesPage> {
    public static MyCasesPage initMyCasesPage() {
        return new MyCasesPage().get();
    }

    @FindBy(xpath = "(//td[contains(@class,\'CASE_NAME\')]//a)[1]")
    private WebElement firstCase;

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

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(xpath = "//a[@class=\"minMaxButton\"]")
    private WebElement minMaxButton;

    @FindBy(id = "EIM_CaseFilter__EIM_SearchMyCaseCreatedOn__FROM")
    private WebElement createdBetweenFrom;

    @FindBy(xpath = "//a[text()[normalize-space()=\'Next\']]")
    private WebElement nextResultPage;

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

    public void openCaseFromListWithRow(String row) {
        String path = "(//td[contains(concat(' ',normalize-space(@class),' '),\'CASE_NAME\')]/a[" + row + "])";
        waits.waitForElementVisibility(By.xpath(path));
        driver.findElement(By.xpath(path)).click();
    }

    public void fillMyCasesFields(MyCases myCases) {
        waits.waitForElementVisibility(createdBetweenFrom);
        createdBetweenFrom.sendKeys(myCases.getCreateBetweenFrom());
    }

    public void checkNotLockedCase() {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = 2;
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstCase);
                if (!isCaseLocked(row)) {
                    foundCount++;
                    clickOnCheckboxByRow(row);
                    saveCaseIdByRow(row,foundCount + "");
                }
                row++;
            }
            if (foundCount < requiredNumberOfFound) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    public void checkNotLockedCase(String amountToFound) {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = new Integer(amountToFound);
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstCase);
                if (!isCaseLocked(row)) {
                    foundCount++;
                    clickOnCheckboxByRow(row);
                    saveCaseIdByRow(row,foundCount + "");
                }
                row++;
            }
            if (foundCount < requiredNumberOfFound) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    private boolean isCaseLocked(int rowNumber) {
        String path = "(//tr[td[contains(@class,\'ROW_LOCK\')]])["
                + rowNumber + "]//td[img[contains(@alt,\'Row locked\')]]";
        try {
            utils.isElementPresent(driver.findElement(By.xpath(path)));
            return true;
        } catch (Exception e) {
            System.out.println("Alert is not locked on row number " + rowNumber);
            return false;
        }
    }

    private void clickOnCheckboxByRow(int rowNumber) {
        String path = "(//td/*[contains(@type,\'checkbox\')])["
                + rowNumber + "]";
        driver.findElement(By.xpath(path)).click();
    }

    private void saveCaseIdByRow(int rowNumber,String namePart) {
        WebElement element = driver.findElement(By.xpath("(//tr//td[contains(@class,'CASE_IDENTIFIER')])"
                + "[" + rowNumber + "]"));
        waits.waitForElementVisibility(element);
        commonDataContainer.putValue("case_" + namePart, element.getText());
    }

    private void clickOnCaseByRow(int rowNumber) {
        System.out.println("Click attempt on alert in row " + rowNumber);
        String path = "(//td[contains(@class,\'CASE_NAME\')]//a)["
                + rowNumber + "]";
        driver.findElement(By.xpath(path)).click();
    }

    public void clickOnFirstNotLocked() {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = 1;
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstCase);
                if (!isCaseLocked(row)) {
                    foundCount++;
                    saveCaseIdByRow(row,foundCount + "");
                    clickOnCaseByRow(row);
                }
                row++;
            }
            if (foundCount < requiredNumberOfFound) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    public String clickExportToCSV() {
        return mapFunction.returnStringFromMapImgOrAllMapValues(MapsOfAltsOfImg.MAP_OF_IMG_ALTS_MY_CASES,
                "export to csv");
    }
}
