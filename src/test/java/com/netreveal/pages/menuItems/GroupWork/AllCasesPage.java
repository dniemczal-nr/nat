package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.valuesMaps.MapsOfAltsOfImg;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;
import java.util.Map;


public class AllCasesPage extends CommonNetRevealPage<AllCasesPage> {
    public static AllCasesPage initAllCasesPage() {
        return new AllCasesPage().get();
    }

    @FindBy(id = "EIM_SearchCase_1__ORGUNIT_ID")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//a[contains(.,\'Search\')][contains(@class,\'textbutton\')]")
    private WebElement searchButton;

    @FindBy(xpath = "//a[descendant::span[text()[normalize-space()=\'Clear\']]]")
    private WebElement clearButton;

    @FindBy(xpath = "//*[contains(@name,\'STATUS_RESOURCE_KEY\')]")
    private WebElement statusDropdown;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCases_CreatedBetween__FROM")
    private WebElement dateFrom;

    @FindBy(id = "EIM_SearchCase_1__EIM_SearchCases_CaseIdentifier")
    private WebElement caseId;

    @FindBy(xpath = "//div[contains(@class,\'SectionDivider DividerSame\')][contains(.,\'OTHER CASE ATTRIBUTES\')]/a")
    private WebElement caseExpandAttributes;

    @FindBy(xpath = "(//td[contains(@class,\'CASE_NAME\')]//a)[1]")
    private WebElement firstCase;

    @FindBy(xpath = "//div[@class=\"warning\"]")
    private WebElement warning;

    @FindBy(xpath = "//a[text()[normalize-space()=\'Next\']]")
    private WebElement nextResultPage;

    @FindBy(id = "back")
    private WebElement backButton;

    @FindBy(xpath = "//div[@class=\'error\']")
    private WebElement errorPrompt;

    @FindBy(xpath = "//td[contains(@class,\'CASE_IDENTIFIER\')]")
    private WebElement firstCaseInTable;

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void putToCommonContainterSearchCaseIdField(String id) {
        System.out.println(commonDataContainer.getValue("caseId"));
        if (id.toLowerCase().equals("saved")) {
            caseId.clear();
            caseId.sendKeys(commonDataContainer.getValue("caseId"));
        } else {
            caseId.clear();
            caseId.sendKeys(id);
        }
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

    private WebElement returnWebElementByNameValue(String nameFieldValue) {
        return mapFunction.returnWebElementFromMapOrAllMapValues(MapsOfNames.MAP_OF_CASE_NAME_FIELDS_ALL_CASES,
                nameFieldValue);
    }

    private void expandOtherAttributesLabel() {
        if (!statusDropdown.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(caseExpandAttributes);
        }
    }

    public void clickOnFirstCaseListed() {
        waits.waitForElementVisibility(firstCase);
        firstCase.click();
    }

    /**
     *
     */
    public void firstNotLockedCase() {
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

    /**
     *
     */

    public void secondNotLockedCase() {
        boolean found = false;
        int row = 1;
        int requiredNumberOfFound = 2;
        int notLocked = 0;
        while (!found) {
            while (row <= 20 && !found) {
                waits.waitForElementVisibility(firstCase);
                if (!isCaseLocked(row)) {
                    ++notLocked;
                    if (foundNthNotLockedCase(requiredNumberOfFound,notLocked)) {
                        found = true;
                        saveCaseIdByRow(row);
                        clickOnCaseByRow(row);
                    }
                }
                row++;
            }
            if (!found) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    private boolean foundNthNotLockedCase(int amountToFound, int currentAmount) {
        return amountToFound == currentAmount;
    }

    private void clickOnCaseByRow(int row) {
        WebElement element = driver.findElement(By.xpath("(//td[contains(@class,\'CASE_NAME\')])["
                + row + "]//a"));
        waits.waitForElementToBeClickableAndClick(element);
    }

    private void saveCaseIdByRow(int row) {
        WebElement element = driver.findElement(By.xpath("(//td[contains(@class,\'CASE_IDENTIFIER\')])["
                + row + "]"));
        waits.waitForElementVisibility(element);
        commonDataContainer.putValue("caseid", element.getText());
    }

    private void saveCaseIdByRow(int rowNumber, String namePart) {
        WebElement element = driver.findElement(By.xpath("(//td[contains(@class,\'CASE_IDENTIFIER\')])["
                + rowNumber + "]"));
        waits.waitForElementVisibility(element);
        commonDataContainer.putValue("case_" + namePart, element.getText());
    }

    private boolean isCaseLocked(int rowNumber) {
        String path = "(//tr/td[contains(@class,\'ROW_LOCK\')])["
                + rowNumber + "]//img";
        try {
            utils.isElementPresent(driver.findElement(By.xpath(path)));
            return true;
        } catch (Exception e) {
            System.out.println("Case is not locked on row number " + rowNumber);
            return false;
        }
    }

    public void fillSearchCaseIdField(String id) {
        WebElement element = returnWebElementByNameValue("case id");
        element.clear();
        String lowerId = id.toLowerCase();
        if (!commonDataContainer.getValue(lowerId).isEmpty()) {
            element.sendKeys(commonDataContainer.getValue(lowerId));
        } else {
            element.sendKeys(commonDataContainer.getValue(id));
        }
    }

    public String performMultiActionByMAName(String maName) {
        return mapFunction.returnStringFromMapImgOrAllMapValues(MapsOfAltsOfImg.MAP_OF_IMG_ALTS_MA_CASES,
                maName);
    }

    public void checkMoreThenOneNotLockedAlert() {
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


    private void clickOnCheckboxByRow(int rowNumber) {
        String path = "(//td/*[contains(@type,\'checkbox\')])["
                + rowNumber + "]";
        driver.findElement(By.xpath(path)).click();
    }

    public boolean checkIsErrorPromptVisible() {
        return checkIsPromptVisibleByWebElementAndMessage(errorPrompt,"CFG-10059");
    }

    /**
     *
     */
    public void checkNotLockedCase(String amountToFound) {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = new Integer(amountToFound);
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstCaseInTable);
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

    public void goToNarrative() {
        WebElement element = driver.findElement(By.xpath("//a[contains(.,\'Narrative\')]"));
        waits.waitForElementToBeClickableAndClick(element);
    }
}
