package com.netreveal.pages.alertDetailsPages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

public class AlertDetailsWlmSepaPage extends AlertDetailsPage<AlertDetailsWlmSepaPage> {

    @FindBy(xpath = "//div[contains(@id,'outerSectionW') and contains(@id,'WatchRecord')]")
    private WebElement watchRecordInformationEntrySection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyActions_Sepa')]"
            + "[not(contains(@id, 'Sepa_1'))]")
    private WebElement primaryKeyActionsSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'KeyActions_Sepa_1')]")
    private WebElement bottomKeyActionsSection;

    @FindBy(xpath = "//a[contains(@id, 'CreateTaskButton')]")
    private WebElement createNewTaskButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Maximise']")
    private WebElement allMatchesSectionMaximiseButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSectionNORDWLM_AlertDetailsAllMatches_EimInt_v46')]"
            + "/ul/li/a[@title = 'Minimise']")
    private WebElement allMatchesSectionMinimiseButton;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'CompleteSWIFTMessage')]")
    private WebElement completeSwiftmessageSection;

    @FindBy(xpath = "//div[contains(@id, 'MessageInfo')]//div[@class = 'sectionContent']")
    private WebElement parsedFieldsSection;

    @FindBy(xpath = "//div[contains(@id, 'outerSection') and contains(@id, 'AllMatchesOutcome')]")
    private WebElement outcomeSection;

    @FindBy(xpath = "//div[contains(@id, 'AllMatches') and contains(@id, 'interactiveListTable')]")
    private WebElement allMatchesTable;

    public static AlertDetailsWlmSepaPage initAlertDetailsWlmSepaPage() {
        return new AlertDetailsWlmSepaPage().get();
    }

    public List<String> getListOfWatchRecordInformationEntrySectionGeneralDataFields() {
        return watchRecordInformationEntrySection.findElements(By.xpath(".//span[contains(@class,'pairLeft')]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<String> getListOfWatchRecordInformationEntrySectionSpecificDataFields() {
        return watchRecordInformationEntrySection.findElements(By.xpath(".//span[contains(@class, 'pairRight')]//th"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<WebElement> getListOfPrimaryKeyActions() {
        return primaryKeyActionsSection.findElements(By.xpath(".//span"));
    }

    public List<WebElement> getListOfBottomKeyActions() {
        return bottomKeyActionsSection.findElements(By.xpath(".//span"));
    }

    public String getCompleteSwiftMessage() {
        return completeSwiftmessageSection.getText();
    }

    public List<String> getListOfParsedFields() {
        return parsedFieldsSection.findElements(By.xpath(".//td[@class = 'map-table-key-cell']"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<WebElement> getListOfOutcomeSectionDropdowns() {
        return outcomeSection.findElements(By.xpath(".//select"));
    }

    public List<String> getListOfOutcomeSectionButtons() {
        return outcomeSection.findElements(By.xpath(".//span[not(contains(@class, 'pair'))]"))
                .stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public List<WebElement> getListOfOutcomeSectionTextareas() {
        return outcomeSection.findElements(By.xpath(".//textarea"));
    }

    public boolean isColumnPresentInAllMatchesTable(String columnName) {
        return utils.isElementPresent(By.xpath("//div[contains(@id, 'AllMatches') and contains(@id, "
                + "'interactiveListTable')]//div[text()='" + columnName + "']"));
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
        return utils.isElementPresent(By.xpath("//a[contains(text(), '" + tabName + "')]"));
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
        waits.waitForElementToBeClickableAndClick(driver.findElement(By.xpath("//a[contains(text(), '"
                + tabName + "')]")));
        utils.waitForTableProcessingToFinish();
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
}