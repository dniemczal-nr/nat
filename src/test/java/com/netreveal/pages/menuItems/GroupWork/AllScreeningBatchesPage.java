package com.netreveal.pages.menuItems.GroupWork;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import ru.yandex.qatools.htmlelements.element.Select;

public class AllScreeningBatchesPage extends CommonNetRevealPage<AllScreeningBatchesPage> {
    public static AllScreeningBatchesPage initAllScreeningBatchesPage() { return new AllScreeningBatchesPage().get();
    }

    @FindBy(id = "WLM_batch_DataSource_EimInt_tokenised_dropdown_WLM_ActiveWLMBatchesFilter_EimInt_select_tokenised_chosen")
    private WebElement dataSourceDropdownList;

    @FindBy(id = "WLM_ActiveWLMBatchesFilter_EimInt__WLM_batchName_EimInt")
    private WebElement batchNameField;

    @FindBy(id = "WLM_ActiveWLMBatchesFilter_EimInt__BATCH_STATE")
    private WebElement batchStatusDropdownList;

    @FindBy(id = "Submit_spanicon")
    private WebElement submitButton;

    public void filterByDataSourceSwiftMxSepaIn() {
        Select dataSource = new Select(dataSourceDropdownList);
        dataSource.selectByVisibleText("SWIFT_MX_SEPA_IN");
    }

    public void filterByStatusEnded() {
        Select status = new Select(dataSourceDropdownList);
        status.selectByVisibleText("Ended");
    }

    public void filterByBatchName(String filename) {
        batchNameField.sendKeys(filename);
    }

    public void clickSubmitButton() {
        submitButton.click();
    }
}