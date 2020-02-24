package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class SelectCasePage extends CommonNetRevealPage<SelectCasePage> {
    public static SelectCasePage initSelectCasePage() {
        return new SelectCasePage().get();
    }

    @FindBy(xpath = "(//tr[td[contains(@class,\'cell_EIM_SearchCasesToLink_SelectCase\')]])[1]//a")
    private WebElement firstCase;

    @FindBy(xpath = "//a[text()[normalize-space()=\'Next\']]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//*[contains(@name,\'STATUS_ID\')]")
    private WebElement statusDropdown;

    @FindBy(xpath = "//div[contains(@class,'SectionDivider DividerSame')]"
            + "[contains(.,\'OTHER CASE ATTRIBUTES\')]/a")
    private WebElement caseExpandAttributes;

    @FindBy(xpath = "//a[contains(.,\'Search\')][contains(@class,\'textbutton\')]")
    private WebElement searchButton;

    public void selectNotLockedCase() {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                waits.waitForElementVisibility(firstCase);
                if (!isCaseLocked(row)) {
                    found = true;
                    saveCaseIdByRow(row);
                    clickOnCaseByRow(row);
                }
                row++;
            }
            if (!found) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    private boolean isCaseLocked(int rowNumber) {
        String path = "(//tr[td[contains(@class,\'cell_EIM_CaseList_CaseID\')]])["
                + rowNumber + "]//img[contains(@alt,\'Row locked\')]";
        try {
            utils.isElementPresent(driver.findElement(By.xpath(path)));
            return true;
        } catch (Exception e) {
            System.out.println("Case is not locked on row number " + rowNumber);
            return false;
        }
    }

    private void clickOnCaseByRow(int row) {
        WebElement element = driver.findElement(By.xpath("(//tr[td[contains(@class,"
                + "\'cell_EIM_SearchCasesToLink_SelectCase\')]])[" + row + "]//a"));
        waits.waitForElementToBeClickableAndClick(element);
    }

    private void saveCaseIdByRow(int row) {
        WebElement element = driver.findElement(By.xpath("(//td[contains(@class,\'cell_EIM_CaseList_CaseID\')])["
                + row + "]"));
        waits.waitForElementVisibility(element);
        commonDataContainer.putValue("caseid", element.getText());
    }

    /**
     * @param mapList - maps of filed names passed by user
     */
    public void fillAllCasesFields(List<Map<String, String>> mapList) {
        expandOtherAttributesLabel();
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                WebElement element = returnWebElementByNameValue(field);
                if (doesElementHaveDropdown(element)) {
                    selectElementByVisibleText(element, value);
                } else {
                    enterValueToFieldOnPage(value, element);
                }
            }
        }
    }

    private void expandOtherAttributesLabel() {
        if (!statusDropdown.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(caseExpandAttributes);
        }
    }

    private WebElement returnWebElementByNameValue(String nameFieldValue) {
        return mapFunction.returnWebElementFromMapOrAllMapValues(MapsOfNames.MAP_OF_CASE_NAME_FIELDS_SELECT_CASES,
                nameFieldValue);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }
}
