package com.netreveal.pages.other;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

import static com.google.common.truth.Truth.assertThat;

public class AlertsComparisonPage extends CommonNetRevealPage<AlertsComparisonPage> {
    public static AlertsComparisonPage initAlertsComparisonPage() {
        return new AlertsComparisonPage().get();
    }

    @FindBy(xpath = "//span[contains(concat(' ',normalize-space(@class),' '),'pairRight "
            + "fieldspan_AXA_GC_wc_FurtherInfo_Compare ')]/textarea")
    private WebElement textareaForFurtherInformationLeft;

    @FindBy(xpath = "//span[contains(concat(' ',normalize-space(@class),' '),'pairRight "
            + "fieldspan_AXA_GC_wc_FurtherInfo_Compare_1 ')]/textarea")
    private WebElement textareaForFurtherInformationRight;

    @FindBy(id = "outerSectionAXA_GC_AlertsComparisonResults")
    private WebElement alertComparisonSummarySection;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Alert_LeftComparison']"
            + "//span[contains(concat(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_Status_Compare')]")
    private WebElement statusValueForLeftAllAlertDetailsSection;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Alert_RightComparison']"
            + "//span[contains(concat(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_Status_Compare')]")
    private WebElement statusValueForRightAllAlertDetailsSection;

    @FindBy(xpath = "//div[@id = 'outerSectionAXA_GC_Alert_LeftComparison']//span"
            + "[contains(concat(' ',normalize-space(@class),' '),'pairRight fieldspan_AXA_GC_CreationDate')]")
    private WebElement creationDateFromLeftSection;

    @FindBy(xpath = "//div[@id = 'outerSectionAXA_GC_Alert_RightComparison']//span"
            + "[contains(concat(' ',normalize-space(@class),' '),'pairRight fieldspan_AXA_GC_CreationDate')]")
    private WebElement creationDateFromRightSection;

    @FindBy(xpath = "//div[@id = 'outerSectionAXA_GC_Alert_LeftComparison']//span"
            + "[contains(concat(' ',normalize-space(@class),' '),'pairRight fieldspan_AXA_GC_CreationDate')]/span")
    private WebElement creationDateFromLeftSectionHighlighted;

    @FindBy(xpath = "//div[@id = 'outerSectionAXA_GC_Alert_RightComparison']//span"
            + "[contains(concat(' ',normalize-space(@class),' '),'pairRight fieldspan_AXA_GC_CreationDate')]/span")
    private WebElement creationDateFromRightSectionHighlighted;

    @FindBy(xpath = "//div[@id = 'outerSectionAXA_GC_Alert_LeftComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '),'pairRight fieldspan_AXA_GC_ModificationDate_Compare')]")
    private WebElement modificationDateFromLeftSection;

    @FindBy(xpath = "//div[@id = 'outerSectionAXA_GC_Alert_RightComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '),'pairRight fieldspan_AXA_GC_ModificationDate_Compare')]")
    private WebElement modificationDateFromRightSection;

    @FindBy(xpath = "//div[@id = 'outerSectionAXA_GC_Alert_LeftComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '),'pairRight fieldspan_AXA_GC_ModificationDate_Compare')]/span")
    private WebElement modificationDateFromLeftSectionHighlighted;

    @FindBy(xpath = "//div[@id = 'outerSectionAXA_GC_Alert_RightComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '),'pairRight fieldspan_AXA_GC_ModificationDate_Compare')]/span")
    private WebElement modificationDateFromRightSectionHighlighted;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_LeftComparison']//span[contains(concat"
            + "(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_IncorporationDate_Compare')]")
    private WebElement incorporationDateFromLeftSection;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_RightComparison']//span[contains(concat"
            + "(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_IncorporationDate_Compare')]")
    private WebElement incorporationDateFromRightSection;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_LeftComparison']//span[contains(concat"
            + "(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_IncorporationDate_Compare')]/span")
    private WebElement incorporationDateFromLeftSectionHighlighted;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_RightComparison']//span[contains(concat"
            + "(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_IncorporationDate_Compare')]/span")
    private WebElement incorporationDateFromRightSectionHighlighted;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_LeftComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_dateOfBirth_Compare')]")
    private WebElement dateOfBirthFromLeftSection;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_RightComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_dateOfBirth_Compare')]")
    private WebElement dateOfBirthFromRightSection;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_LeftComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_dateOfBirth_Compare')]/span")
    private WebElement dateOfBirthFromLeftSectionHighlighted;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_RightComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_dateOfBirth_Compare')]/span")
    private WebElement dateOfBirthFromRightSectionHighlighted;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_LeftComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_BlackFlag_Compare')]")
    private WebElement blacklistedFromLeftSection;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_RightComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_BlackFlag_Compare')]")
    private WebElement blacklistedFromRightSection;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_LeftComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_BlackFlag_Compare')]/span")
    private WebElement blacklistedFromLeftSectionHighlighted;

    @FindBy(xpath = "//div[@id = 'AXA_GC_Customer_RightComparison']//span[contains"
            + "(concat(' ',normalize-space(@class),' '), 'pairRight fieldspan_AXA_GC_BlackFlag_Compare')]/span")
    private WebElement blacklistedFromRightSectionHighlighted;

    public boolean areDuplicatedSectionsPresent(List<String> sectionsList) {
        boolean result = true;
        String path;
        List<WebElement> sections;
        for (String element : sectionsList) {
            path = "//ul[@class = 'heading configuratorTabs']//h3/a[contains(text(), '" + element + "')]";
            sections = driver.findElements(By.xpath(path));
            result &= (sections.size() == 2);
        }
        return result;
    }

    public boolean areFieldsPresentForAllAlertDetailsSections(List<String> fieldsList) {
        String leftSectionPath;
        String rightSectionPath;
        for (String element : fieldsList) {
            leftSectionPath =
                    "//div[@id = 'outerSectionAXA_GC_Alert_LeftComparison']//label[text() = '"
                            + element + "']";
            rightSectionPath =
                    "//div[@id = 'outerSectionAXA_GC_Alert_RightComparison']//label[text() = '"
                            + element.trim() + "']";
            if (!utils.isElementPresent(By.xpath(leftSectionPath))) {
                return false;
            } else if (!utils.isElementPresent(By.xpath(rightSectionPath))) {
                return false;
            }
        }
        return true;
    }

    public boolean areFieldsPresentForAllDetailsCustomerSections(List<String> fieldsList) {
        String leftSectionPath;
        String rightSectionPath;
        for (String element : fieldsList) {
            leftSectionPath =
                    "//div[@id = 'outerSectionAXA_GC_Customer_LeftComparison']//label[text() = '"
                            + element + "']";
            rightSectionPath =
                    "//div[@id = 'outerSectionAXA_GC_Customer_RightComparison']//label[text() = '"
                            + element + "']";
            if (!utils.isElementPresent(By.xpath(leftSectionPath))) {
                return false;
            } else if (!utils.isElementPresent(By.xpath(rightSectionPath))) {
                return false;
            }
        }
        return true;
    }

    public boolean areFieldsPresentForCustomerAlertDataSections(List<String> fieldsList) {
        String leftSectionPath;
        String rightSectionPath;
        for (String element : fieldsList) {
            leftSectionPath =
                    "//div[@id = 'outerSectionAXA_GC_AlertCustomer_LeftComparison']//label[text() = '"
                            + element + "']";
            rightSectionPath =
                    "//div[@id = 'outerSectionAXA_GC_AlertCustomer_RightComparison']//label[text() = '"
                            + element + "']";
            if (!utils.isElementPresent(By.xpath(leftSectionPath))) {
                return false;
            } else if (!utils.isElementPresent(By.xpath(rightSectionPath))) {
                return false;
            }
        }
        return true;
    }

    public boolean areAlertIdsPresentForAlertComparisonSummaryTableSection() throws Exception {
        List<String> alertIds = scenarioDataContainer.getValues(ScenarioDataContainer.Property.alertId);

        String alertIdColumnPath = "//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]";
        waits.waitForElementVisibility(By.xpath(alertIdColumnPath));

        for (String alertId : alertIds) {
            String alertIdElementPath = "//a[contains(text(),'" + alertId + "')]";
            if (!utils.isElementPresent(By.xpath(alertIdColumnPath + alertIdElementPath))) {
                return false;
            }
        }
        return true;
    }

    public boolean areFieldsPresentForWatchListSections(List<String> fieldsList) {
        String leftSectionPath;
        String rightSectionPath;
        for (String element : fieldsList) {
            leftSectionPath =
                    "//div[@id = 'AXA_GC_WCList_LeftComparison']//label[text() = '" + element + "']";
            rightSectionPath =
                    "//div[@id = 'outerSectionAXA_GC_WCList_RightComparison']//label[text() = '" + element + "']";
            if (!utils.isElementPresent(By.xpath(leftSectionPath))) {
                return false;
            } else if (!utils.isElementPresent(By.xpath(rightSectionPath))) {
                return false;
            }
        }
        return true;
    }

    public boolean areTextAreasPresent() {
        boolean result = utils.isElementPresent(textareaForFurtherInformationLeft);
        return result & utils.isElementPresent(textareaForFurtherInformationRight);
    }

    public boolean isAlertComparisonSummarySectionPresent() {
        return utils.isElementPresent(alertComparisonSummarySection);
    }

    public List<String> getStatusesFromAllAlertDetailsSection() {
        List<String> statuses = new ArrayList<>();
        statuses.add(statusValueForLeftAllAlertDetailsSection.getText());
        statuses.add(statusValueForRightAllAlertDetailsSection.getText());
        return statuses;
    }

    public List<String> getExpectedStatusesForAllAlertDetailsSection() {
        List<String> statuses = new ArrayList<>();
        statuses.add("Whitelisted");
        statuses.add("Whitelisted");
        return statuses;
    }

    public void clickOnAllSectionNames() {
        By xpath = By.xpath("//h3/a");
        List<WebElement> sectionNamesList = driver.findElements(xpath);
        assertThat(sectionNamesList.size() == 13);
        for (WebElement element : sectionNamesList) {
            waits.waitForElementToBeClickableAndClick(element);
        }
    }

    public int getCountOfErrorMessages() {
        By xpath = By.xpath("//div[@class = 'error']");
        return driver.findElements(xpath).size();
    }

    public void isHighlightingWorkingCorrectlyForCreationDateFields() {
        String checkedFields = "Creation Date";
        if (utils.isElementPresent(creationDateFromLeftSectionHighlighted)) {
            waits.waitForElementVisibility(creationDateFromRightSectionHighlighted);

            checkIfFieldsHaveDifferentValuesOrPrintMessageIfEmpty(creationDateFromLeftSectionHighlighted,
                    creationDateFromRightSectionHighlighted, checkedFields);
        } else {
            waits.waitForElementVisibility(creationDateFromLeftSection);
            waits.waitForElementVisibility(creationDateFromRightSection);

            checkIfFieldsHaveTheSameValuesOrPrintMessageIfEmpty(creationDateFromLeftSection,
                    creationDateFromRightSection, checkedFields);
        }
    }

    public void isHighlightingWorkingCorrectlyForModificationDateFields() {
        String checkedFields = "Modification Date";
        if (utils.isElementPresent(modificationDateFromLeftSectionHighlighted)) {
            waits.waitForElementVisibility(modificationDateFromRightSectionHighlighted);

            checkIfFieldsHaveDifferentValuesOrPrintMessageIfEmpty(modificationDateFromLeftSectionHighlighted,
                    modificationDateFromRightSectionHighlighted, checkedFields);
        } else {
            waits.waitForElementVisibility(modificationDateFromLeftSection);
            waits.waitForElementVisibility(modificationDateFromRightSection);

            checkIfFieldsHaveTheSameValuesOrPrintMessageIfEmpty(modificationDateFromLeftSection,
                    modificationDateFromRightSection, checkedFields);
        }
    }

    public void isHighlightingWorkingCorrectlyForIncorporationDateFields() {
        String checkedFields = "Incorporation Date";
        if (utils.isElementPresent(incorporationDateFromLeftSectionHighlighted)) {
            waits.waitForElementVisibility(incorporationDateFromRightSectionHighlighted);

            checkIfFieldsHaveDifferentValuesOrPrintMessageIfEmpty(incorporationDateFromLeftSectionHighlighted,
                    incorporationDateFromRightSectionHighlighted, checkedFields);
        } else {
            waits.waitForElementVisibility(incorporationDateFromLeftSection);
            waits.waitForElementVisibility(incorporationDateFromRightSection);

            checkIfFieldsHaveTheSameValuesOrPrintMessageIfEmpty(incorporationDateFromLeftSection,
                    incorporationDateFromRightSection, checkedFields);
        }
    }

    public void isHighlightingWorkingCorrectlyForDateOfBirthFields() {
        String checkedFields = "Date of Birth";
        if (utils.isElementPresent(dateOfBirthFromLeftSectionHighlighted)) {
            waits.waitForElementVisibility(dateOfBirthFromRightSectionHighlighted);

            checkIfFieldsHaveDifferentValuesOrPrintMessageIfEmpty(dateOfBirthFromLeftSectionHighlighted,
                    dateOfBirthFromRightSectionHighlighted, checkedFields);
        } else {
            waits.waitForElementVisibility(dateOfBirthFromLeftSection);
            waits.waitForElementVisibility(dateOfBirthFromRightSection);

            checkIfFieldsHaveTheSameValuesOrPrintMessageIfEmpty(dateOfBirthFromLeftSection,
                    dateOfBirthFromRightSection, checkedFields);
        }
    }

    public void isHighlightingWorkingCorrectlyForBlacklistedFields() {
        String checkedFields = "Blacklisted";
        if (utils.isElementPresent(blacklistedFromLeftSectionHighlighted)) {
            waits.waitForElementVisibility(blacklistedFromRightSectionHighlighted);

            checkIfFieldsHaveDifferentValuesOrPrintMessageIfEmpty(blacklistedFromLeftSectionHighlighted,
                    blacklistedFromRightSectionHighlighted, checkedFields);
        } else {
            waits.waitForElementVisibility(blacklistedFromLeftSection);
            waits.waitForElementVisibility(blacklistedFromRightSection);

            checkIfFieldsHaveTheSameValuesOrPrintMessageIfEmpty(blacklistedFromLeftSection,
                    blacklistedFromRightSection, checkedFields);
        }
    }

    private void checkIfFieldsHaveTheSameValuesOrPrintMessageIfEmpty(
            WebElement leftField, WebElement rightField, String checkedFields) {
        if (!leftField.getText().equals(" ") && !rightField.getText().equals(" ")) {
            assertThat(leftField.getText().equals(rightField.getText()));
        } else {
            Logger logger = Logger.getLogger(AlertsComparisonPage.class.getName());
            logger.info(checkedFields + "fields were empty. Cannot check if highlighting works properly.");
        }
    }

    private void checkIfFieldsHaveDifferentValuesOrPrintMessageIfEmpty(
            WebElement leftField, WebElement rightField, String checkedFields) {
        if (!leftField.getText().equals(" ") || !rightField.getText().equals(" ")) {
            assertThat(!leftField.getText().equals(rightField.getText()));
        } else {
            Logger logger = Logger.getLogger(AlertsComparisonPage.class.getName());
            logger.info(checkedFields + "fields were empty. Cannot check if highlighting works properly.");
        }
    }
}