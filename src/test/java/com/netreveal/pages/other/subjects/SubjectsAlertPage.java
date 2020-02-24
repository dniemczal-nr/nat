package com.netreveal.pages.other.subjects;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CommonDataContainer;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class SubjectsAlertPage extends CommonNetRevealPage<SubjectsAlertPage> {

    public static SubjectsAlertPage initSubjectsAlertPage() {
        return new SubjectsAlertPage().get();
    }

    @FindBy(xpath = "//a[*[contains(text(),\'Submit\')]]")
    private WebElement submitButton;

    @FindBy(xpath = "(//*[contains(@class,\'ddb\')]//a[contains(@class,\'controllerElement\')])[1]")
    private WebElement newPersonalSubjectButton;

    @FindBy(xpath = "(//*[contains(@class,\'ddb\')]//a[contains(@class,\'controllerElement\')])[2]")
    private WebElement newCorporateSubjectButton;

    @FindBy(xpath = "//a[img[contains(@alt,\'Create Subject\')]]")
    private WebElement newSubjectPickerButton;

    @FindBy(xpath = "//a[*[*[contains(@alt,\'Link another Subject\')]]]")
    private WebElement linkAnotherSubjectButton;

    @FindBy(xpath = "(//tr/td[contains(@class,\'UNLINK_IMG_SRC\')]//a)[1]")
    private WebElement unlinkFirstSubjectButton;

    @FindBy(xpath = "//a[*[contains(text(),\'Search\')]]")
    private WebElement searchButton;

    @FindBy(xpath = "//td[contains(@class,\'check\')]/*[contains(@type,\'checkbox\')]")
    private WebElement checkFirstSubjectInput;

    @FindBy(xpath = "//a[*[*[contains(@alt,\'Link Subject to Current Alert\')]]]")
    private WebElement linkToCurrentAlertButton;

    @FindBy(xpath = "//span[img[contains(@alt,\'Date of Birth Calendar Control\')]]//input")
    private WebElement dateOfBirthSubjectInput;

    @FindBy(xpath = "//a[*[contains(text(),\'Save\')]]")
    private WebElement saveButton;

    @FindBy(xpath = "//a[contains(text(),\'Audit Log\')]")
    private WebElement auditLogSubjectButton;

    @FindBy(xpath = "//div[@class=\'success\']")
    private WebElement successPrompt;

    @FindBy(xpath = "//div[@class=\"warning\"]")
    private WebElement warning;

    @FindBy(id = "back")
    private WebElement backButton;

    @FindBy(xpath = "//a[text()[normalize-space()=\'Next\']]")
    private WebElement nextResultPage;

    @FindBy(xpath = "//a[*[contains(@alt,\'Copy\')]]")
    private WebElement copyFirstSubjectButton;

    @FindBy(xpath = "(//a[*[contains(text(),\'Save\')]])[3]")
    private WebElement saveCopyButton;

    @FindBy(xpath = "//th[contains(@class,\'PARTY_TYPE\')]/div[contains(@class,\'DataTables_sort_wrapper\')])")
    private WebElement subjectTypeHeader;

    @FindBy(xpath = "//th[@class=\'PARTY_TYPE_TEXT sorting ui-state-default sorting_desc\']")
    private WebElement sortDesc;

    @FindBy(xpath = "//th[@class=\'ASSOCIATED_PARTY_TYPE sorting ui-state-default sorting_desc\']")
    private WebElement sortDescCase;

    @FindBy(xpath = "//div[text()=\'Subject Type\']")
    private WebElement sortByType;

    @FindBy(xpath = "//*[contains(@name,\'ASSOCIATED_PARTY_COMPANY_NAME\')]")
    private WebElement nameLastName;

    public void clickOnSubmitButton() {
        waits.waitForElementToBeClickableAndClick(submitButton);
    }

    public void fillNewSubjectsFields(List<Map<String, String>> mapList) {
        waits.waitForElementVisibility(submitButton);
        fillFieldsForListOfValuesByMapAndFieldName(mapList,MapsOfNames.MAP_OF_NEW_SUBJECT_FIELDS);
    }

    public void fillCopiedSubjectsFields(List<Map<String, String>> mapList) {
        waits.waitForElementVisibility(saveCopyButton);
        fillFieldsForListOfValuesByMapAndFieldName(mapList,MapsOfNames.MAP_OF_NEW_SUBJECT_FIELDS);
    }

    public void fillSearchSubjectsFields(List<Map<String, String>> mapList) {
        waits.waitForElementVisibility(searchButton);
        fillFieldsForListOfValuesByMapAndFieldName(mapList,MapsOfNames.MAP_OF_SEARCH_SUBJECT_FIELDS);
    }


    private void fillFieldsForListOfValuesByMapAndFieldName(List<Map<String,
            String>> mapList,Map<String,String> mapOfNames) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                WebElement element = mapFunction.returnWebElementByNameValueAndMap(field,mapOfNames);
                if (doesElementHaveDropdown(element)) {
                    selectElementByVisibleText(element, value);
                } else {
                    enterValueToFieldOnPage(value, element);
                }
            }
        }
    }

    public void createNewPersonalSubject() {
        waits.waitForElementToBeClickableAndClick(newSubjectPickerButton);
        hoverOverOneClickSecond(newSubjectPickerButton,newPersonalSubjectButton);
    }

    public void createNewCorporateSubject() {
        waits.waitForElementToBeClickableAndClick(newSubjectPickerButton);
        hoverOverOneClickSecond(newSubjectPickerButton,newCorporateSubjectButton);
    }

    public void clickOnLinkAnotherSubject() {
        waits.waitForElementToBeClickableAndClick(linkAnotherSubjectButton);
    }
    
    private void hoverOverOneClickSecond(WebElement elementToHover,WebElement element) {
        new Actions(driver)
            .moveToElement(elementToHover)
            .moveToElement(element)
            .click()
            .build()
            .perform();
    }

    public void clickOnUnlinkFirstListedSubject() {
        waits.waitForElementToBeClickableAndClick(unlinkFirstSubjectButton);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void checkFirstSubjectInSearchResult() {
        waits.waitForElementToBeClickableAndClick(checkFirstSubjectInput);
    }

    public void clickOnLinkToCurrentAlertIcon() {
        waits.waitForElementToBeClickableAndClick(linkToCurrentAlertButton);
    }

    /**
     *
     */
    public void openFirstNotLockedListedSubject() {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                String path = "(//tr/td[contains(concat(' ',normalize-space(@class),' '),'ASSOCIATED_PARTY_NAME')]/a)["
                        + row + "]";
                waits.waitForElementToBeClickableAndClick(By.xpath(path));
                if (utils.isElementPresent(warning) && warning.isDisplayed()) {
                    new Actions(driver).pause(2000)
                            .moveToElement(backButton)
                            .click()
                            .build()
                            .perform();
                    row++;
                } else {
                    found = true;
                }
            }
            if (!found) {
                nextResultPage.click();
                row = 1;
            }
        }
    }

    /**
     *
     */
    public void checkNotLockedSubject(String amountToFound) {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = new Integer(amountToFound);
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(checkFirstSubjectInput);
                if (!isSubjectLocked(row)) {
                    foundCount++;
                    clickOnCheckboxByRow(row);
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

    private boolean isSubjectLocked(int rowNumber) {
        String path = "(//tr/td[contains(@class,\'ROW_LOCK\')])["
                + rowNumber + "]//img";
        try {
            utils.isElementPresent(driver.findElement(By.xpath(path)));
            return true;
        } catch (Exception e) {
            System.out.println("Subject is not locked on row number " + rowNumber);
            return false;
        }
    }

    public void enterValidDateOfBirthToEditSubject() {
        waits.waitForElementVisibility(dateOfBirthSubjectInput);
        dateOfBirthSubjectInput.clear();
        dateOfBirthSubjectInput.sendKeys("01/01/1985");
    }

    public void clickOnSaveSubject() {
        waits.waitForElementToBeClickableAndClick(saveButton);
    }

    public void clickOnSubjectAuditLog() {
        waits.waitForElementToBeClickableAndClick(auditLogSubjectButton);
    }

    public void clickCopyFirstListedSubject() {
        waits.waitForElementToBeClickableAndClick(copyFirstSubjectButton);
    }

    public void clickOnSaveCopySubject() {
        waits.waitForElementToBeClickableAndClick(saveCopyButton);
    }

    public void waitForSaveCopyButton() {
        waits.waitForElementVisibility(saveCopyButton);
    }

    public void clickTwiceOnSubjectTypeColumnHeader() {
        waits.waitForElementToBeClickableAndClick(subjectTypeHeader);
        waits.waitForElementToBeClickableAndClick(subjectTypeHeader);
    }

    private boolean sortResultBySubjectType(WebElement element) {
        waits.waitForElementToBeClickable(sortByType);
        String path = "//div[text()=\'Subject Type\']";
        try {
            element.isDisplayed();
            System.out.println(">> Table is sorted in CORRECT order moving to the next step");
            return true;
        } catch (Exception e) {
            if (!sortByType.isDisplayed()) {
                utils.scrolldownToElementIsBelowScreen(path,true);
            }
            new Actions(driver).pause(3000)
                    .moveToElement(sortByType)
                    .click()
                    .build()
                    .perform();
            waits.waitForTime(5000);
            sortResultBySubjectType(element);
            return true;
        }
    }

    public boolean sortResultBySubjectTypeAlert() {
        return sortResultBySubjectType(sortDesc);
    }

    public boolean sortResultBySubjectTypeCase() {
        return sortResultBySubjectType(sortDescCase);
    }

    public void saveNameOrLastName() {
        CommonDataContainer cdc = CommonDataContainer.getInstance();
        cdc.putValue("subjectName",nameLastName.getText());
    }

    public void searchForSavedSubjectName() {
        WebElement element = mapFunction.returnWebElementByNameValueAndMap("subject name",
                MapsOfNames.MAP_OF_SEARCH_SUBJECT_FIELDS);
        element.sendKeys(commonDataContainer.getValue("subjectName"));
    }
}
