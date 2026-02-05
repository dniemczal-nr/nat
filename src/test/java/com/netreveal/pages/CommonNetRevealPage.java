package com.netreveal.pages;

import com.frameworkium.core.ui.pages.BasePage;
import com.netreveal.support.ScenarioDataContainer;
import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;

import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

public class CommonNetRevealPage<T extends CommonNetRevealPage<T>> extends BasePage<T> {
    private static final String sHeaderPath = "//h1";
    private static final String sAlternativeHeaderId = "content";
    public static ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    public Utils utils = new Utils();
    public Waits waits = new Waits();
    @FindBy(xpath = ".//div[contains(@class, 'dataTables_processing')]")
    protected WebElement processingTable;
    @FindBy(xpath = "//div[contains(@class,'notification warning')]//p[contains(text(),'locked')] "
                    + "| //div[contains(@class,'notification warning')]//p[contains(text(),'in use by other')]")
    protected WebElement entityLockedNotification;
    @FindBy(xpath = "//td[contains(text(),'No records found')]")
    protected WebElement noRecordsFound;
    @FindBy(xpath = sHeaderPath)
    private WebElement header;
    @FindBy(id = sAlternativeHeaderId)
    private WebElement alternativeHeader;
    @FindBy(id = "screenId")
    private WebElement footer;
    @FindBy(xpath = "//div[@class='pi-button-body']")
    private WebElement ftsSearchButton;
    @FindBy(xpath = "//input[@class='nw-search-box-input pi-text-box']")
    private WebElement ftsSearchTextBox;
    @FindBy(id = "back")
    private WebElement backButton;
    @FindBy(xpath = "//a[contains(@title, 'Refresh')]")
    private WebElement refreshButton;
    @FindBy(xpath = "(//div[contains(@class, 'error' ) or contains(@class, 'warning')])")
    private WebElement errorOrWarningMessage;
    @FindBy(xpath = "//div[contains(@class, 'ab-notification')]")
    private WebElement notificationMessage;

    @FindBy(xpath = "//nav[contains(@id,'mainMenu')]")
    private WebElement navigationMenu;

    public static CommonNetRevealPage initCommonNetRevealPage() {
        return (CommonNetRevealPage) new CommonNetRevealPage().get();
    }

    public String getsHeaderPath() {
        return sHeaderPath;
    }

    public String getsAlternativeHeaderId() {
        return sAlternativeHeaderId;
    }

    public WebElement getHeader() {
        return header;
    }

    public WebElement getFooter() {
        return footer;
    }

    private WebElement getFtsSearchButton() {
        return ftsSearchButton;
    }

    private WebElement getFtsSearchTextBox() {
        waits.waitForElementToBeClickable(ftsSearchTextBox);
        return ftsSearchTextBox;
    }

    public void searchUsingFreeTextSearch(String name) {
        getFtsSearchButton().click();
        getFtsSearchTextBox().clear();
        getFtsSearchTextBox().sendKeys(name);
        getFtsSearchButton().click();
    }

    public String getPageFooter() {
        return getFooter().getText();
    }

    public String getPageHeader() {
        waits.waitForProcessingToFinish(processingTable);
        return getHeader().getText();
    }

    public void clickBackButton() {
        waits.waitForElementToBeClickableAndClick(backButton);
        waits.waitForProcessingToFinish(processingTable);
    }

    public WebElement getBackButton() {
        return backButton;
    }

    public void clickRefreshButton() {
        waits.waitForElementToBeClickableAndClick(refreshButton);
    }

    public void expandAllCollapsedElementsOnPageWithIterator() {
        String xpath = "//a[contains(@class,'collapsed')]";
        List<WebElement> elements = driver.findElements(By.xpath(xpath));
        Iterator itr = elements.iterator();
        waits.waitForElementToBeClickable(elements.get(0));
        itr.next();
        for (WebElement element : elements) {
            waits.waitForElementToBeClickableAndClick(element);
            if (itr.hasNext()) {
                waits.waitForElementVisibility((WebElement) itr.next());
            }
        }
    }

    public void expandAllCollapsedElementsOnPage() {
        waits.waitForElementVisibility(By.xpath("//table[contains(@class, 'mainScreenTable')]"));
        By xpath = By.xpath("//a[contains(@class,'collapsed')]");
        List<WebElement> elements = driver.findElements(xpath);
        for (WebElement element : elements) {
            try {
                Thread.sleep(500);
            } catch (InterruptedException e) {
                e.printStackTrace();
            }
            waits.waitForElementToBeClickableAndClick(element);
        }
    }

    public boolean isEntityLockedNotificationPresent() {
        waits.waitForProcessingToFinish(processingTable);
        return utils.isElementPresent(entityLockedNotification);
    }

    public boolean isErrorOrWarningMessagePresent() {
        return utils.isElementPresent(errorOrWarningMessage);
    }

    public String getNotificationMessage() {
        return notificationMessage.getText();
    }

    public WebElement getErrorOrWarningMessageWebElement() {
        return errorOrWarningMessage;
    }

    public void logThatEntityIsLocked() throws Exception {
        logger.error(" <<< Entity IS LOCKED by another process >>> ");
        throw new Exception();
    }

    public boolean isItemPresent(String pathToMenuItem) {
        WebElement iterElement = navigationMenu;
        for (Iterator<String> it = Arrays.stream(pathToMenuItem.split("->")).iterator(); it.hasNext(); ) {
            String submenuText = it.next();
            if (it.hasNext()) {
                iterElement = getSubmenuByText(iterElement, submenuText);
            } else {
                iterElement = getLastLevelMenuItem(iterElement, submenuText);
            }
            if (iterElement == null) {
                return false;
            }
        }
        return true;
    }

    public boolean isSubmenuPresent(String pathToSubmenu) {
        WebElement iterElement = navigationMenu;
        for (Iterator<String> it = Arrays.stream(pathToSubmenu.split("->")).iterator(); it.hasNext(); ) {
            String submenuText = it.next();
            iterElement = getSubmenuByText(iterElement, submenuText);
            if (iterElement == null) {
                return false;
            }
        }
        return true;
    }

    private WebElement findChildElementByXpath(WebElement iterElement, String xpath) {
        WebElement toReturn = null;
        try {
            toReturn = iterElement.findElement(By.xpath(xpath));
        } catch (NoSuchElementException e) {
            logger.debug("No element found for xpath: {}", xpath);
        }
        return toReturn;
    }

    private WebElement getLastLevelMenuItem(WebElement iterElement, String submenuText) {
        String xpath = "./div/ul/li/a[text()='%s']".formatted(submenuText);
        return findChildElementByXpath(iterElement, xpath);
    }

    private WebElement getSubmenuByText(WebElement iterElement, String submenuText) {
        String xpath = "./div/ul/li/span[text()='%s']/..".formatted(submenuText);
        return findChildElementByXpath(iterElement, xpath);
    }
}