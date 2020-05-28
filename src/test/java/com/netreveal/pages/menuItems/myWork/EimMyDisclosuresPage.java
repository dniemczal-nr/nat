package com.netreveal.pages.menuItems.myWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Utils;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.stream.Collectors;

import static com.netreveal.support.ScenarioDataContainer.Property.disclosureId;

public class EimMyDisclosuresPage extends CommonNetRevealPage<EimMyDisclosuresPage> {

    @FindBy(xpath = "//table[contains(@id, 'Disclosure')]//tbody")
    private WebElement disclosureTable;

    public static EimMyDisclosuresPage initEimMyDisclosuresPage() {
        return new EimMyDisclosuresPage().get();
    }

    public void startEditingFirstNotLockedDisclosure() {
        waits.waitForElementVisibility(disclosureTable);
        waits.waitForElementToBeClickableAndClick(disclosureTable.findElement(By.xpath(".//a[text()='Edit'][1]")));
    }

    public void saveIdOfFirstEditableDisclosure() {
        waits.waitForElementVisibility(disclosureTable);
        scenarioDataContainer.putValue(disclosureId, disclosureTable.findElement(By.xpath(".//")));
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
}