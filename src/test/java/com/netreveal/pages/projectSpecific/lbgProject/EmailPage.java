package com.netreveal.pages.projectSpecific.lbgProject;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.pages.HomePage;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.WebElement;

public class EmailPage extends CommonNetRevealPage<HomePage> {

    @FindBy(xpath = "//*[@title=\"Settings\"]")
    public static WebElement settings;

    @FindBy(xpath = "//*[@aria-label=\"Display settings\"]")
    public static WebElement displaySettings;

    @FindBy(xpath = "//*[@id='_ariaId_233']")
    public static WebElement readingPane;

    @FindBy(xpath = "//*[@aria-label='Let me select the message']")
    public static WebElement letMeSelectMessage;

    @FindBy(xpath = "//*[@aria-label='Select the first message in the list']")
    public static WebElement selectFirstMessage;

    @FindBy(xpath = "//*[@id='_ariaId_230']")
    public static WebElement cancel;

    @FindBy(xpath = "//*[@class=\"image _az_w owaimg csimg image-r_txt-png\"]")
    public static WebElement download;

    @FindBy(xpath = "//*[@class=\"_lv_01 lvHighlightSubjectClass lvHighlightAllClass\"]")
    public static WebElement subjectName;

}
