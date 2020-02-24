package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class SelectCaseGroupPage extends CommonNetRevealPage<SelectCaseGroupPage> {
    public static SelectCaseGroupPage initSelectCaseGroupPage() {
        return new SelectCaseGroupPage().get();
    }

    @FindBy(xpath = "(//tr[td[contains(@class,\'cell_EIM_Name\')]])[1]//a")
    private WebElement firstCaseGroup;

    @FindBy(xpath = "//a[text()[normalize-space()=\'Next\']]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//div[contains(@class,\'SectionDivider DividerSame\')]"
            + "[contains(.,\'OTHER CASE GROUP ATTRIBUTES\')]/a")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//a[contains(.,\'Search\')][contains(@class,\'textbutton\')]")
    private WebElement searchButton;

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
        if (!typeSubTypeDropDown.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(typeSubTypeDropDown);
        }
    }

    private WebElement returnWebElementByNameValue(String nameFieldValue) {
        return mapFunction.returnWebElementFromMapOrAllMapValues(MapsOfNames.MAP_OF_CASE_GROUP_NAME_FIELDS_SELECT_CASES,
                nameFieldValue);
    }

    public void selectNotLockedCase() {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                waits.waitForElementVisibility(firstCaseGroup);
                if (!isCaseGroupLocked(row)) {
                    found = true;
                    saveCaseIdByRow(row);
                    clickOnCaseGroupByRow(row);
                }
                row++;
            }
            if (!found) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    private boolean isCaseGroupLocked(int rowNumber) {
        String path = "(//tr[td[contains(@class,\'pick_class_from_EIM\')]])["
                + rowNumber + "]//img[contains(@alt,\'Row locked\')]";
        try {
            utils.isElementPresent(driver.findElement(By.xpath(path)));
            return true;
        } catch (Exception e) {
            System.out.println("Case Group is not locked on row number " + rowNumber);
            return false;
        }
    }

    private void clickOnCaseGroupByRow(int row) {
        WebElement element = driver.findElement(By.xpath("(//tr[td[contains(@class,\'cell_EIM_Name\')]])["
                + row + "]//a"));
        waits.waitForElementToBeClickableAndClick(element);
    }

    private void saveCaseIdByRow(int row) {
        WebElement element = driver.findElement(By.xpath("(//td[contains(@class,\'cell_EIM_Name\')])["
                + row + "]"));
        waits.waitForElementVisibility(element);
        commonDataContainer.putValue("casegroupname", element.getText());
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

}
