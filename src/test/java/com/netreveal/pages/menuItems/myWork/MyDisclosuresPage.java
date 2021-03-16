package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.ScenarioDataContainer;
import org.openqa.selenium.By;
import org.openqa.selenium.InvalidArgumentException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.ArrayList;
import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.casesNames;
import static com.netreveal.support.ScenarioDataContainer.Property.disclosureIds;

public class MyDisclosuresPage extends CommonNetRevealPage<MyDisclosuresPage> {

    @FindBy(xpath = "//tr[contains(@id, 'HeaderRow')]")
    private WebElement tableHeaderRow;

    @FindBy(xpath = "(//table[contains(@id, 'PendingDisclosures')]//tr[not(contains(@id, 'HeaderRow'))])[1]")
    private WebElement firstRow;

    @FindBy(xpath = "(//td[contains(@class, 'mainSubject')]/a)[1]")
    private WebElement firstMainSubjectHyperlink;

    @FindBy(xpath = "(//td[contains(@class, 'caseName')]/a)[1]")
    private WebElement firstCaseNameHyperlink;

    @FindBy(xpath = "(//td[contains(@class, 'Edit')]/a)[1]")
    private WebElement firstActionEditHyperlink;

    @FindBy(xpath = "(//td[contains(@class, 'ViewAudit')]/a)[1]")
    private WebElement firstActionViewAuditHyperlink;

    @FindBy(xpath = "//span[text() = 'Search Disclosures']")
    private WebElement searchDisclosuresButton;

    @FindBy(xpath = "//table[contains(@id, 'Disclosures')]")
    private WebElement disclosuresTable;

    public static MyDisclosuresPage initMyDisclosuresPage() {
        return new MyDisclosuresPage().get();
    }

    public List<String> getListOfToolbarButtons() {
        By buttons = By.xpath("//div[@id = 'topButtons-NORDEIM_MyPendingDisclosures']/a/span");
        List<WebElement> list = driver.findElements(buttons);
        List<String> buttonsList = new ArrayList<>();
        list.forEach(webElement -> buttonsList.add(webElement.getText()));
        return buttonsList;
    }

    public List<String> getListOfToolbarButtonsLabels() {
        By labels = By.xpath("//div[@id = 'topButtons-NORDEIM_MyPendingDisclosures']/a/span/img");
        List<WebElement> list = driver.findElements(labels);
        List<String> labelsList = new ArrayList<>();
        list.forEach(webElement -> labelsList.add(webElement.getAttribute("alt")));
        return labelsList;
    }

    public void goToTab(String tabName) {
        By xpath = By.xpath("//a[text() = '" + tabName + "']");
        waits.waitForElementToBeClickableAndClick(driver.findElement(xpath));
    }

    public List<String> getListOfTableColumns() {
        waits.waitForElementVisibility(disclosuresTable);
        return utils.getColumnNamesFromTable(disclosuresTable);
    }

    public boolean isHyperlinkPresent(String columnName) {
        waits.waitForElementVisibility(firstRow);
        switch (columnName) {
            case "Main Subject":
                return utils.isElementPresent(firstMainSubjectHyperlink);
            case "Case Name":
                return utils.isElementPresent(firstCaseNameHyperlink);
            case "Action: Edit":
                return utils.isElementPresent(firstActionEditHyperlink);
            case "Action: View Audit Log":
                return utils.isElementPresent(firstActionViewAuditHyperlink);
            default:
                throw new InvalidArgumentException(columnName);
        }
    }

    public void clickOnLinkFromColumn(String columnName) {
        switch (columnName) {
            case "Main Subject":
                waits.waitForElementToBeClickableAndClick(firstMainSubjectHyperlink);
                break;
            case "Case Name":
                waits.waitForElementToBeClickableAndClick(firstCaseNameHyperlink);
                break;
            case "Action: Edit":
                waits.waitForElementToBeClickableAndClick(firstActionEditHyperlink);
                break;
            case "Action: View Audit Log":
                waits.waitForElementToBeClickableAndClick(firstActionViewAuditHyperlink);
                break;
            default:
                throw new InvalidArgumentException(columnName);
        }
    }

    public void saveFirstNotLockedDisclosureIds(int number) {
        List<String> disclosuresIdsList = new ArrayList<>();
        for (int i = 1; i <= number; i++) {
            By xpath = By.xpath("(//td[@class = 'unlockedIcon']"
                    + "/following-sibling::td[contains(@class, 'DisclosureID')])[" + i + "]");
            disclosuresIdsList.add(driver.findElement(xpath).getText());
        }
        if (!disclosuresIdsList.isEmpty()) {
            ScenarioDataContainer.getInstance().putValue(disclosureIds, disclosuresIdsList);
        } else {
            throw new IllegalStateException();
        }
    }

    public void selectCheckBoxesForSavedDisclosures() throws Exception {
        for (Object disclosureId : scenarioDataContainer.getValues(disclosureIds)) {
            By xpath = By.xpath("//td[contains(@class, 'DisclosureID') and text() = '" + disclosureId + "']"
                    + "/preceding-sibling::td//input[@type = 'checkbox']");
            driver.findElement(xpath).click();
        }
    }

    public void clickActionButton(String button) {
        By xpath = By.xpath("//div[@id = 'topButtons-NORDEIM_MyPendingDisclosures']/a/span[text() = '" + button + "']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public List<String> getDisclosuresIds() {
        By xpath = By.xpath("//td[contains(@class, 'DisclosureID')]");
        return driver.findElements(xpath).stream().map(WebElement::getText).collect(Collectors.toList());
    }

    public void saveFirstNotLockedCasesNames(int number) {
        List<String> casesNamesList = new ArrayList<>();
        for (int i = 1; i <= number; i++) {
            By xpath = By.xpath("(//td[@class = 'unlockedIcon']"
                    + "/following-sibling::td[contains(@class, 'caseName')])[" + i + "]");
            casesNamesList.add(driver.findElement(xpath).getText());
        }
        if (!casesNamesList.isEmpty()) {
            ScenarioDataContainer.getInstance().putValue(casesNames, casesNamesList);
        } else {
            throw new IllegalStateException();
        }
    }

    public void clickSearchDisclosuresButton() {
        waits.waitForElementToBeClickableAndClick(searchDisclosuresButton);
    }

    public void clickOnEditActionForSavedCaseName(String caseName) {
        By xpath = By.xpath("//a[text() = '" + caseName + "']/following::td/a[text() = 'Edit']");
        waits.waitForElementToBeClickableAndClick(xpath);
    }

    public void clickOnEditActionForFirstDisclosure() {
        By xpath = By.xpath("(//a[text() = 'Edit'])[1]");
        waits.waitForElementToBeClickableAndClick(xpath);
    }
}
