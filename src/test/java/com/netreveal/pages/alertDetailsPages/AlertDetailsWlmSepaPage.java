package com.netreveal.pages.alertDetailsPages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

public class AlertDetailsWlmSepaPage extends AlertDetailsPage<AlertDetailsWlmSepaPage> {
    @FindBy(xpath = "//div[contains(@id, 'AllMatches')]//table/tbody[1]")
    private WebElement allMatchesTableBody;

    @FindBy(xpath = "//div[contains(@id, 'AllMatches')]//table/thead[2]")
    private WebElement allMatchesTableHead;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyActions_Sepa_1')]")
    private WebElement bottomKeyActionsSection;

    @FindBy(xpath = "//span[contains(@class, 'Complete')]")
    private WebElement completeSwiftMessage;

    @FindBy(xpath = "//a[contains(@id, 'CreateTaskButton')]")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Maximise']")
    private WebElement maximiseButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Minimise']")
    private WebElement minimiseButton;

    @FindBy(xpath = "//a[contains(text(), 'Parsed')]")
    private WebElement parsedFieldsTabLink;

    @FindBy(xpath = "//table[contains(@class, 'map-table')]/tbody")
    private WebElement parsedFieldsTable;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyActions_Sepa')]"
            + "[not(contains(@id, 'Sepa_1'))]")
    private WebElement primaryKeyActionsSection;

    @FindBy(xpath = "//div[contains(@id,'outerSectionW') and contains(@id,'WatchRecord')]")
    private WebElement watchRecordInformationEntrySection;
    private WebElement allMatchesSectionMaximiseButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Minimise']")
    private WebElement allMatchesSectionMinimiseButton;

    public static AlertDetailsWlmSepaPage initAlertDetailsWlmSepaPage() {
        return new AlertDetailsWlmSepaPage().get();
    }

    public List<WebElement> getListOfWatchRecordInformationEntrySectionGeneralDataFields() {
        return watchRecordInformationEntrySection.findElements(By.xpath(".//span[contains(@class,'pairLeft')]"));
    }

    public List<WebElement> getListOfWatchRecordInformationEntrySectionSpecificDataFields() {
        return watchRecordInformationEntrySection.findElements(By.xpath(".//span[contains(@class, 'pairRight')]//th"));
    }

    public List<WebElement> getListOfPrimaryKeyActions() {
        return primaryKeyActionsSection.findElements(By.xpath(".//span"));
    }

    public List<WebElement> getListOfBottomKeyActions() {
        return bottomKeyActionsSection.findElements(By.xpath(".//span"));
    }

    @Override
    public void addNote(String note) {
    }

    @Override
    public boolean isButtonOnToolbarVisible(String buttonName) {
        return false;
    }

    @Override
    public boolean isTabPresent(String tabName) {
        return false;
    }

    @Override
    public boolean isElementPresent(String element) {
        return false;
    }

    @Override
    public boolean findProvidedNotesText(String text) {
        return false;
    }

    @Override
    public List<WebElement> getRelatedAlerts() {
        return null;
    }

    @Override
    public String getAlertsId() {
        return null;
    }

    @Override
    public String getAlertsStatus() {
        return null;
    }

    @Override
    public String getAssignedToValue() {
        return null;
    }

    @Override
    public void openTab(String tabName) {
        switch (tabName) {
            case "Parsed Fields":
                waits.waitForElementToBeClickableAndClick(parsedFieldsTabLink);
                break;
            default:
                throw new IllegalArgumentException();
        }
        waitForProcessingToFinish();
    }

    @Override
    public void maximizeSection(String section) {
        switch (section) {
            case "All Matches":
                if (!utils.isElementPresent(allMatchesSectionMinimiseButton)) {
                    waits.waitForElementToBeClickableAndClick(allMatchesSectionMaximiseButton);
                    waits.waitForElementToBeClickable(allMatchesSectionMinimiseButton);
                }
                break;
            default:
                break;
        }
    }

    @Override
    public void openAlertsCase() {
    }

    public void clickNewTaskButton() {
        maximizeSection("All Matches");
        waits.waitForElementToBeClickableAndClick(createNewTaskButton);
    }

    private void maximiseAllMatchesSection() {
        if (!utils.isElementPresent(minimiseButton)) {
            waits.waitForElementToBeClickableAndClick(maximiseButton);
        }
    }

    public Map<String, String> getHighlightedParsedFieldsAsMap() {
        Map<String, String> parsedFields = new HashMap<>();
        List<WebElement> highlightedRows = getHighlightedRowsFromParsedFields();
        for (WebElement row : highlightedRows) {
            parsedFields.put(row.findElement(By.xpath(".//td[1]")).getText(),
                    getHighlightedValueFromParsedField(row.findElement(By.xpath(".//td[2]"))));
        }
        return parsedFields;
    }

    private String getHighlightedValueFromParsedField(WebElement cell) {
        return cell.findElements(By.xpath(".//span[contains(@class, 'H')]")).stream()
                .map(WebElement::getText)
                .collect(Collectors.joining(" "));
    }

    private List<WebElement> getHighlightedRowsFromParsedFields() {
        waits.waitForElementVisibility(parsedFieldsTable);
        return parsedFieldsTable.findElements(By.xpath(".//tr[td/span[contains(@class, 'H')]]"));
    }

    public List<String> getHighlightedAllMatches() {
        maximiseAllMatchesSection();
        waits.waitForElementVisibility(allMatchesTableBody);
        return allMatchesTableBody.findElements(By.xpath(".//td[contains(@class, 'MATCH_DATA')]/span"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public List<String> getHighlightedTextInCompleteSwiftMessage() {
        waits.waitForElementVisibility(completeSwiftMessage);
        return completeSwiftMessage.findElements(By.xpath(".//span"))
                .stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }
}