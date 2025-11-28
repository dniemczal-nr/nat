package com.netreveal.pages.menuItems.watchlistManager.processing;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.Config;
import org.openqa.selenium.By;
import org.openqa.selenium.remote.LocalFileDetector;
import org.openqa.selenium.remote.RemoteWebElement;

import java.io.File;
import java.io.IOException;

public class BatchProcessingFirstPage extends CommonNetRevealPage<BatchProcessingFirstPage> {

    public static BatchProcessingFirstPage initBatchProcessingFirstPage() {
        return new BatchProcessingFirstPage().get();
    }

    public void addFileForBatchProcessing(String fileName) throws IOException {
        waits.waitForProcessingToFinish(processingTable);
        String uniqueText = utils.getTextWithUniqueTimestamp(fileName);
        String attachFileButtonXpath = "//input[contains(@type,'file')][contains(@name, 'FILE_PATH')]";
        scenarioDataContainer.putValue("batchfileName", uniqueText);
        RemoteWebElement uploadInputElement = (RemoteWebElement) driver.findElement(
                By.xpath(attachFileButtonXpath));
        uploadInputElement.setFileDetector(new LocalFileDetector());
        File file = new File(Config.getBatchwatchTestFilesFolderPath() + File.separator + fileName);
        String usersConfigFilePath = file.getAbsolutePath();
        uploadInputElement.sendKeys(usersConfigFilePath);
        //        String fullPath = new File(Config.getBatchwatchTestFilesFolderPath() + File.separator + fileName)
        //                .getCanonicalPath();
        //        attachFileButton.sendKeys(fullPath);
    }
}
