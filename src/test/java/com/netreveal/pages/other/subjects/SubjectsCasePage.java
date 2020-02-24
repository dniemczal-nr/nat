package com.netreveal.pages.other.subjects;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.CommonDataContainer;
import com.util.valuesMaps.MapsOfAltsOfImg;
import com.util.valuesMaps.MapsOfNames;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

public class SubjectsCasePage extends CommonNetRevealPage<SubjectsCasePage> {

    public static SubjectsCasePage initSubjectsCasePage() {
        return new SubjectsCasePage().get();
    }


    @FindBy(xpath = "//td[contains(@class,\'ASSOCIATED_PARTY_NAME_AI\')]")
    private WebElement firstSubject;

    @FindBy(xpath = "//a[*[contains(text(),\'Submit\')]]")
    private WebElement submitButton;

    @FindBy(xpath = "(//*[contains(@class,\'ddb\')]//a[contains(@class,\'controllerElement\')])[1]")
    private WebElement newPersonalSubjectButton;

    @FindBy(xpath = "(//*[contains(@class,\'ddb\')]//a[contains(@class,\'controllerElement\')])[2]")
    private WebElement newCorporateSubjectButton;

    @FindBy(xpath = "//a[*[contains(@alt,\'Create Subject\')]]")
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
    private WebElement linkToCurrentCaseButton;

    @FindBy(xpath = "(//tr/td[contains(@class,\'ASSOCIATED_PARTY_NAME\')]/a)[1]")
    private WebElement firstListedSubject;

    @FindBy(xpath = "//span[img[contains(@alt,\'Date of Birth Calendar Control\')]]//input")
    private WebElement dateOfBirthSubjectInput;

    @FindBy(xpath = "//a[*[contains(text(),\'Save\')]]")
    private WebElement saveButton;

    @FindBy(xpath = "//a[contains(text(),\'Audit Log\')]")
    private WebElement auditLogSubjectButton;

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

    @FindBy(xpath = "//div[text()=\'Subject Type\']")
    private WebElement sortByType;

    @FindBy(xpath = "//*[contains(@name,\'ASSOCIATED_PARTY_COMPANY_NAME\')]")
    private WebElement nameLastName;

    @FindBy(xpath = "//a[img[contains(@alt,\'Linked As\')]]")
    private WebElement linkedAs;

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


    public void fillFieldsForListOfValuesByMapAndFieldName(List<Map<String,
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
        waits.waitForElementToBeClickableAndClick(newPersonalSubjectButton);
    }

    public void createNewCorporateSubject() {
        waits.waitForElementToBeClickableAndClick(newSubjectPickerButton);
        waits.waitForElementToBeClickableAndClick(newCorporateSubjectButton);
    }

    public void clickOnLinkAnotherSubject() {
        waits.waitForElementToBeClickableAndClick(linkAnotherSubjectButton);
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

    public void clickOnLinkToCurrentCaseIcon() {
        waits.waitForElementToBeClickableAndClick(linkToCurrentCaseButton);
    }

    /**
     *
     */
    public void openFirstNotLockedListedSubject() {
        boolean found = false;
        int row = 1;
        while (!found) {
            while (row <= 20 && !found) {
                String path = "(//tr/td[contains(concat(\' \',normalize-space(@class),\' \'),"
                        + "\'ASSOCIATED_PARTY_NAME\')]/a)[" + row + "]";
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

    public boolean sortResultBySubjectType() {
        waits.waitForElementToBeClickable(sortByType);
        String path = "//div[text()=\'Subject Type\']";
        try {
            sortDesc.isDisplayed();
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
            sortResultBySubjectType();
            return true;
        }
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

    public void checkMoreThenOneSubject() {
        int foundCount = 0;
        int row = 1;
        int requiredNumberOfFound = 2;
        while (foundCount < requiredNumberOfFound) {
            while (row <= 20 && foundCount < requiredNumberOfFound) {
                waits.waitForElementVisibility(firstSubject);
                if (!isSubjectLocked(row)) {
                    foundCount++;
                    clickOnCheckboxByRow(row);
                    saveSubjectNameByRow(row,foundCount + "");
                }
                row++;
            }
            if (foundCount < requiredNumberOfFound) {
                row = 1;
                nextResultPage.click();
            }
        }
    }

    private boolean isSubjectLocked(int row) {
        return false;
    }

    private void saveSubjectNameByRow(int rowNumber, String namePart) {
        WebElement element = driver.findElement(By.xpath("(//td[contains(@class,\'ASSOCIATED_PARTY_NAME_AI\')])["
                + rowNumber + "]"));
        waits.waitForElementVisibility(element);
        commonDataContainer.putValue("subject_" + namePart, element.getText());
    }

    private void clickOnCheckboxByRow(int rowNumber) {
        String path = "(//td/*[contains(@type,\'checkbox\')])["
                + rowNumber + "]";
        driver.findElement(By.xpath(path)).click();
    }

    public String performMultiActionByMAName(String maName) {
        return mapFunction.returnStringFromMapImgOrAllMapValues(MapsOfAltsOfImg.MAP_OF_IMG_ALTS_MA_SUBJECT_CASE,
                maName);
    }


    public void clickLinkedAs() {
        waits.waitForElementToBeClickableAndClick(linkedAs);
    }
}
