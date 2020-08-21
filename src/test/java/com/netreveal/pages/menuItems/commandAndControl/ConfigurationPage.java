package com.netreveal.pages.menuItems.commandAndControl;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.LinkedList;
import java.util.List;
import java.util.Map;

import static com.netreveal.support.Utils.getMapsFromTable;

public class ConfigurationPage extends CommonNetRevealPage<ConfigurationPage> {

    @FindBy(xpath = "//span[contains(@id, \"channel_add_button\")]")
    private WebElement addChannelButton;

    @FindBy(xpath = "//table[contains(@id, \"listTable\")]/tbody/tr[2]/td[contains(@class, \"channel_name\")]/a")
    private WebElement firstChannelNameOnChannelsList;

    @FindBy(xpath = "//table[contains(@id, 'data_source')]/tbody")
    private WebElement dataSourcesTableBody;

    @FindBy(xpath = "//table[contains(@id, 'data_source')]/tbody/tr[1]")
    private WebElement dataSourcesTableHead;

    @FindBy(xpath = "//a[text()='Next']")
    private WebElement nextButton;

    public static ConfigurationPage initConfigurationPage() {
        return new ConfigurationPage().get();
    }

    public void goToAddChannelScreen() {
        waits.waitForElementToBeClickableAndClick(addChannelButton);
    }

    public void selectFirstChannelFromChannelsList() {
        waits.waitForElementToBeClickableAndClick(firstChannelNameOnChannelsList);
    }

    public List<Map<String, String>> getCommonRowsInDataSourcesTable(List<Map<String, String>> expected) {
        waits.waitForElementVisibility(dataSourcesTableBody);
        List<Map<String, String>> table = getMapsFromTable(dataSourcesTableBody, dataSourcesTableHead);
        return utils.getCommonRowsFromTwoMapLists(table, expected);
    }

    public List<String> getTabularViewFields() {
        waits.waitForElementVisibility(dataSourcesTableBody);
        List<String> tabularViewFields = new LinkedList<>();
        dataSourcesTableBody.findElements(By.xpath(".//tr[not(contains(@id, 'Header')) and "
                + "td[contains(@class,'tabular_')]/input[@value='Y']]/td[contains(@class, 'field_name')]"))
                .forEach(element -> tabularViewFields.add(element.getText()));
        while (utils.isElementPresent(nextButton)) {
            nextButton.click();
            waitProcessingToFinish();
            waits.waitForElementVisibility(dataSourcesTableBody);
            dataSourcesTableBody.findElements(By.xpath(".//tr[not(contains(@id, 'Header')) and "
                    + "td[contains(@class,'tabular_')]/input[@value='Y']]/td[contains(@class, 'field_name')]"))
                    .forEach(element -> tabularViewFields.add(element.getText()));
        }
        return tabularViewFields;
    }
}
