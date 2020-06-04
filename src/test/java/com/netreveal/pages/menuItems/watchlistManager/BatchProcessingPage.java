package com.netreveal.pages.menuItems.watchlistManager;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.pages.BatchProcessing;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class BatchProcessingPage extends CommonNetRevealPage<BatchProcessingPage> {

    @FindBy(xpath = "//select[contains(@id, 'DATA_SOURCE_NAME')]")
    private WebElement dataSource;

    @FindBy(xpath = "//select[contains(@id, 'TRANSFORMER')]")
    private WebElement dataSourceTransformer;

    @FindBy(xpath = "//input[contains(@id, 'entirefilepath')]")
    private WebElement entireFilePath;

    @FindBy(xpath = "//span[contains(@id, 'Process')]")
    private WebElement processButton;

    public static BatchProcessingPage initBatchProcessingPage() {
        return new BatchProcessingPage().get();
    }

    public void processFile(BatchProcessing batchProcessing) {
        waits.waitForElementVisibility(dataSource);
        utils.selectElementByVisibleText(dataSource, batchProcessing.getDataSources());
        utils.selectElementByVisibleText(dataSourceTransformer, batchProcessing.getDataSourceTransfromer());
        entireFilePath.sendKeys(batchProcessing.getEntireFilePath());
        processButton.click();
    }
}
