package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.caseName;
import static com.netreveal.support.ScenarioDataContainer.Property.disclosureId;

public class EimMyDisclosuresPage extends CommonNetRevealPage<EimMyDisclosuresPage> {
    @FindBy(xpath = "//td[contains(@class, 'dateCreated')]")
    private List<WebElement> dateCreatedColumnsValues;

    @FindBy(xpath = "//th[contains(@class, 'dateCreated')]")
    private WebElement dateCreatedHeader;

    @FindBy(xpath = "//table[contains(@id, 'Disclosure')]//tbody")
    private WebElement disclosureTable;

    public static EimMyDisclosuresPage initEimMyDisclosuresPage() {
        return new EimMyDisclosuresPage().get();
    }

    public void startEditingFirstNotLockedDisclosure() {
        waits.waitForElementVisibility(disclosureTable);
        saveNameOfFirstEditableCase();
        waits.waitForElementToBeClickableAndClick(disclosureTable.findElement(By.xpath("//tr[not(descendant::img)]"
                + "[1]//a[text() ='Edit']")));
    }

    public void startEditingFirstNotLockedDisclosureOf(String username) {
        waits.waitForElementVisibility(disclosureTable);
        saveIdOfFirstEditableDisclosureOf(username);
        waits.waitForElementToBeClickableAndClick(disclosureTable.findElement(By.xpath("//tr[not(descendant::img) "
                + "and descendant::td[text()='" + username + "']][1]//a[text() ='Edit']")));
    }

    public void saveIdOfFirstEditableDisclosure() {
        waits.waitForElementVisibility(disclosureTable);
        scenarioDataContainer.putValue(disclosureId, disclosureTable.findElement(By.xpath("//tr[not(descendant::img)]"
                + "[1]//td[contains(@class, 'DisclosureID')]")).getText());
    }

    public void saveIdOfFirstEditableDisclosureOf(String username) {
        waits.waitForElementVisibility(disclosureTable);
        scenarioDataContainer.putValue(disclosureId, disclosureTable.findElement(By.xpath("//tr[not(descendant::img) "
                + "and descendant::td[text()='" + username + "']][1]//td[contains(@class, 'DisclosureID')]"))
                .getText());
    }

    public void saveNameOfFirstEditableCase() {
        waits.waitForElementVisibility(disclosureTable);
        scenarioDataContainer.putValue(caseName, disclosureTable.findElement(By.xpath("//tr[not(descendant::img)]"
                + "[1]//td[contains(@class, 'caseName')]")).getText());
    }

    public List<String> getDisclosuresIds() {
        waits.waitForElementVisibility(disclosureTable);
        return disclosureTable.findElements(By.xpath("//td[contains(@class, 'DisclosureID')]")).stream()
                .map(WebElement::getText)
                .collect(Collectors.toList());
    }

    public List<String> getDisclosureTableColumns() {
        return Utils.getColumnNamesFromTable(disclosureTable);
    }

    public void openCaseBySavedName() throws Exception {
        waits.waitForElementVisibility(disclosureTable);
        System.out.println("CASE NAME");
        System.out.println(scenarioDataContainer.getValue(caseName));
        disclosureTable.findElement(By.xpath("//td[contains(@class, 'caseName')]//a[text()='"
                + scenarioDataContainer.getValue(caseName) + "']")).click();
    }

    public boolean isColumnAndValuesInAscOrder(String columnName) {
        boolean isOrdered;
        switch (columnName) {
            case "Date Created":
                isOrdered = isColumnOrdered(dateCreatedHeader);
                isOrdered &= utils.getDatesInAscOrder(dateCreatedColumnsValues, "dd/MM/yyyy")
                        .equals(utils.getListOfWebElementText(dateCreatedColumnsValues));
                break;
            default:
                return false;
        }
        return isOrdered;
    }

    private boolean isColumnOrdered(WebElement column) {
        waits.waitForElementVisibility(column);
        return utils.isElementPresent(column.findElement(By.xpath(".//a/img[contains(@alt, 'Asc')]")));
    }
}