package com.netreveal.pages.menuItems.MyWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class MyAlertsPage extends CommonNetRevealPage<MyAlertsPage> {
    public static MyAlertsPage initMyActiveAlertsPage() {
        return new MyAlertsPage().get();
    }

    @FindBy(xpath = "//th[@class=\"AGE_IN_DAYS sorting ui-state-default\"]/div[@class=\"DataTables_sort_wrapper\"]")
    private WebElement ageInDaysColumn;

    @FindBy(xpath = "//a[@id=\"ToolTables_EIM_MyAlertsSearchResults_interactiveListTable_8\"]/span")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "//a[@id=\"ToolTables_EIM_MyAlertsSearchResults_interactiveListTable_24\"]/input")
    private WebElement descriptionCheckbox;

    @FindBy(xpath = "//div[@class=\"DTTT_collection_background\"]")
    private WebElement background;

    @FindBy(xpath = "//th[@class=\"DESCRIPTION sorting ui-state-default\"]")
    private WebElement descriptionLabel;

    public Boolean checkOpenForColumn(String name) {
        return ageInDaysColumn.getText().equals(name);
    }

    public void selectDescriptionToBeVisible() {
        plusMinusColumns.click();
        if (!(descriptionCheckbox.isSelected())) {
            descriptionCheckbox.click();
        }
        background.click();
        waits.waitForElementInvisibility(descriptionCheckbox);
        waits.waitForElementVisibility(descriptionLabel);
    }

    public void selectDescriptionToBeInvisible() {
        plusMinusColumns.click();
        if (descriptionCheckbox.isSelected()) {
            descriptionCheckbox.click();
        }
        background.click();
        waits.waitForElementInvisibility(descriptionCheckbox);
    }

    public boolean isDescriptionVisible() {
        return utils.isElementPresent(By.xpath("//th[@class='DESCRIPTION sorting ui-state-default']"));
    }
}