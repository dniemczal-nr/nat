package com.netreveal.pages.menuItems.watchlistManager.processing;

import com.netreveal.pages.CommonNetRevealPage;
import org.junit.Assert;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.List;
import java.util.Map;

import static com.google.common.truth.Truth.assertThat;

public class BatchProcessingSecondPage extends CommonNetRevealPage<BatchProcessingSecondPage> {

    public static BatchProcessingSecondPage initBatchProcessingSecondPage() {
        return new BatchProcessingSecondPage().get();
    }

    @FindBy(xpath = "//input[contains(@name, 'PROCESSING_GROUP_NAME')]//preceding-sibling::span")
    public WebElement processingGroupApp;

    @FindBy(xpath = "//input[contains(@name, 'DATA_SOURCE_NAME')]//preceding-sibling::span")
    public WebElement dataSourcesApp;

    @FindBy(xpath = "//input[contains(@name, 'TRANSFORMER_TXT')]//preceding-sibling::span")
    public WebElement dataSourcesTransformerApp;

    @FindBy(xpath = "//input[contains(@name, 'ENCODING')]//preceding-sibling::span")
    public WebElement encodingApp;

    @FindBy(xpath = "//input[contains(@name, 'FIELD_SEPARATOR_TXT')]//preceding-sibling::span")
    public WebElement fieldSeparatorApp;

    @FindBy(xpath = "//input[contains(@name, 'SEPARATOR_IGNORE_ENCLOSE_TXT')]//preceding-sibling::span")
    public WebElement ignoreInstancesApp;

    @FindBy(xpath = "//input[contains(@name, 'MULTI_VALUE_SEPARATOR_TXT')]//preceding-sibling::span")
    public WebElement multiValueFieldSeparatorApp;

    @FindBy(xpath = "//input[contains(@name, 'FILE_PATH')]//preceding-sibling::span")
    public WebElement filePathApp;

    @FindBy(xpath = "//input[contains(@name, 'ENRICHMENT_REQUIRED')]")
    public WebElement enrichmentRequiredApp;

    @FindBy(xpath = "//input[contains(@name, 'SERVER_NAME')]//preceding-sibling::span")
    public WebElement serverNameApp;

    public void presentValuesOfBatchProcessing(List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            switch (field.toLowerCase()) {
                case "processing group":
                    if (processingGroupApp != null) {
                        assertThat(value.equalsIgnoreCase(processingGroupApp.getText())).isTrue();
                    }
                    break;
                case "data sources":
                    if (dataSourcesApp != null) {
                        assertThat(value.equalsIgnoreCase(dataSourcesApp.getText())).isTrue();
                    }
                    break;
                case "data source transformer":
                    if (dataSourcesTransformerApp != null) {
                        assertThat(value.equalsIgnoreCase(dataSourcesTransformerApp.getText())).isTrue();
                    }
                    break;
                case "encoding":
                    if (encodingApp != null) {
                        assertThat(value.equalsIgnoreCase(encodingApp.getText())).isTrue();
                    }
                    break;
                case "field separator character":
                    if (fieldSeparatorApp != null) {
                        assertThat(value.equalsIgnoreCase(fieldSeparatorApp.getText())).isTrue();
                    }
                    break;
                case "ignore instances of separator character enclosed by":
                    if (ignoreInstancesApp != null) {
                        assertThat(value.equalsIgnoreCase(ignoreInstancesApp.getText())).isTrue();
                    }
                    break;
                case "multi field separator":
                    System.out.println("MFS");
                    if (multiValueFieldSeparatorApp != null) {
                        assertThat(value.equalsIgnoreCase(multiValueFieldSeparatorApp.getText())).isTrue();
                    }
                    break;
                case "entire file path":
                    if (filePathApp != null) {
                        assertThat(value.equalsIgnoreCase(filePathApp.getText())).isTrue();
                    }
                    break;
                case "enrichment required (y/n)":
                    assertThat(value.equalsIgnoreCase(enrichmentRequiredApp.getAttribute("value"))).isTrue();
                    break;
                case "server name":
                    if (serverNameApp != null) {
                        assertThat(value.equalsIgnoreCase(serverNameApp.getText())).isTrue();
                    }
                    break;
                default:
                    Assert.fail("No such fieldname");
            }
        }
    }
}
