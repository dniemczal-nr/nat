package com.netreveal.pages.menuItems.watchlistManager.processing;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.io.File;
import java.io.IOException;

public class BatchProcessingFirstPage extends CommonNetRevealPage<BatchProcessingFirstPage> {

    public static BatchProcessingFirstPage initBatchProcessingFirstPage() {
        return new BatchProcessingFirstPage().get();
    }

    @FindBy(xpath = "//input[contains(@type,'file')][contains(@name, 'FILE_PATH')]")
    private WebElement attachFileButton;


    public void addFileForBatchProcessing(String fileName) throws IOException {
        waits.waitForProcessingToFinish(processingTable);
        String uniqueText = utils.getTextWithUniqueTimestamp(fileName);
        scenarioDataContainer.putValue("batchfileName", uniqueText);
        String fullPath = new File(Config.getBatchwatchTestFilesFolderPath() + File.separator + fileName)
                .getCanonicalPath();
        attachFileButton.sendKeys(fullPath);
        //WebElement dropArea = driver.findElement(By.xpath("//div[contains(@id,'drag')]"));
        //Utils.dropFileInDragAndDropField(file, dropArea, 0, 0);
    }
}
