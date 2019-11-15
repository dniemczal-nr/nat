package com.netreveal.pages.menuItems.CommandAndControl;

import com.netreveal.pages.CommonNetRevealPage;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.List;


public class ReportBuilderSavedReportsPage extends CommonNetRevealPage<ReportBuilderSavedReportsPage> {

    @FindBy(id = "sys_cc_search_reports_section__SEARCH_CHANNEL_ID")
    private WebElement channelDropdown;

    @FindBy(id = "sys_cc_search_reports_sectiontab")
    private WebElement savedReportsTab;

    @FindBy(id = "Search")
    private WebElement searchButton;

    @FindBy(id = "sys_cc_saved_reports_section_listTable")
    private WebElement savedReportsResultsTable;

    public static ReportBuilderSavedReportsPage initReportBuilderSavedReportsPage() {
        return new ReportBuilderSavedReportsPage().get();
    }

    public boolean doesReportsTableContainsAnyRows() {
        waits.waitForElementVisibility(savedReportsResultsTable);
        List<WebElement> rows = driver.findElements(By.xpath(
                "//table[@id='sys_cc_saved_reports_section_listTable']"
                        + "/tbody/tr[contains(@id, 'sys_cc_saved_reports_sectionrow')]"));
        try {
            return rows.size() >= 1;
        } catch (Exception e) {
            throw new IllegalStateException(e);
        }
    }

    public void selectOptionFromChannelDropdown(String option) {
        waits.waitForElementToBeClickable(channelDropdown);
        new Select(channelDropdown).selectByVisibleText(option);
    }

    public void selectSavedReportsTab() {
        waits.waitForElementToBeClickableAndClick(savedReportsTab);
    }

    public void clickSearchButton() {
        waits.waitForElementToBeClickableAndClick(searchButton);
    }
}
