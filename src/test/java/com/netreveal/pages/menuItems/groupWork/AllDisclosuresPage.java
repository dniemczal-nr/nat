package com.netreveal.pages.menuItems.groupWork;

import com.netreveal.pages.CommonNetRevealPage;
import com.util.DownloadHelper;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

public class AllDisclosuresPage extends CommonNetRevealPage<AllDisclosuresPage> {
    public static AllDisclosuresPage initAllDisclosuresPage() {
        return new AllDisclosuresPage().get();
    }

    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;

    @FindBy(xpath = "//h1[contains(text(), 'Edit Disclosure')]")
    private WebElement editDisclosurePageHeader;

    @FindBy(xpath = "//a[@title='Select View' and @class!='menuClickPoint']")
    private WebElement selectViewDropdown;

    @FindBy(xpath = "//a[contains(@type,'button') and @title='Generic']")
    private WebElement selectGenericViewButton;

    @FindBy(xpath = "//a[contains(@type,'button') and @title='FinCEN']")
    private WebElement selectFinCENViewButton;

    @FindBy(xpath = "//input[contains(@id, 'CreatedBetween__FROM')]")
    private WebElement createdBetweenFromInput;

    @FindBy(xpath = "//button[@data-handler='today']")
    private WebElement todayButton;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(xpath = "(//td[contains(@class, 'Preview')])[1]/a")
    private WebElement previewButtonForFirstDisclosure;

    public void clickClearButtonToClearSearchCriteria() {
        waits.waitForElementToBeClickableAndClick(clearButton);
    }

    public void verifyUserIsPresentOnEditDisclosurePage() {
        waits.waitForElementVisibility(editDisclosurePageHeader);
    }

    public void changeSearchView(String view) {
        waits.waitForElementToBeClickableAndClick(selectViewDropdown);
        if (view.equals("Generic")) {
            waits.waitForElementToBeClickableAndClick(selectGenericViewButton);
        } else if (view.equals("FinCEN")) {
            waits.waitForElementToBeClickableAndClick(selectFinCENViewButton);
        } else {
            logger.error("FAIL  {}", "There is no such view to choose");
        }
    }

    public void searchDisclosuresCreatedToday() {
        waits.waitForElementToBeClickableAndClick(createdBetweenFromInput);
        waits.waitForElementToBeClickableAndClick(todayButton);
    }

    public void clickSearch() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }

    public void clickPreviewButtonForFirstDisclosure() {
        DownloadHelper downloadHelper = new DownloadHelper();
        downloadHelper.prepareDownloadDirectory();
        waits.waitForElementToBeClickableAndClick(previewButtonForFirstDisclosure);
    }

    public void validateReportPdfIsDownloadedSuccessfully() {
        DownloadHelper downloadHelper = new DownloadHelper();
        try {
            downloadHelper.waitForFileDownload();
            if (!downloadHelper.isReportPdfDownloaded()) {
                throw new RuntimeException("Report PDF was not downloaded successfully");
            }
        } catch (Exception ex) {
            try {
                String href = previewButtonForFirstDisclosure.getAttribute("href");
                String filename = "report.pdf";
                downloadHelper.verifyDownloadedFileName(driver, href, filename);
            } catch (Exception e) {
                throw new RuntimeException("Error verifying downloaded file name", e);
            }
        }
    }
}