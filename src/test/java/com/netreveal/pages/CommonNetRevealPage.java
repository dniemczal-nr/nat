package com.netreveal.pages;

import com.frameworkium.core.ui.pages.*;
import com.netreveal.support.*;
import com.netreveal.support.pages.MenuItemHelper.MenuItemsSnapshot;
import org.openqa.selenium.*;
import org.openqa.selenium.support.*;

import java.util.*;

import static com.google.common.truth.Truth.assertThat;

public class CommonNetRevealPage<T extends CommonNetRevealPage<T>> extends BasePage<T> {
    private static final String sHeaderPath = "//h1";
    private static final String sAlternativeHeaderId = "content";
    public ScenarioDataContainer scenarioDataContainer = ScenarioDataContainer.getInstance();
    public Utils utils = new Utils();
    public Waits waits = new Waits();
    @FindBy(xpath = "//div[contains(@class, 'dataTables_processing')] | //*[@id='SNB_WLM_AlertsSearchResults_interactiveListTable_processing']")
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

    /**
     * Waits for processing to finish using optimized polling with stale element handling.
     * Should be used in steps instead of directly calling Waits methods.
     */
    public void waitForProcessingToFinishOptimized() {
        By processingLocator = By.xpath(utils.getLocatorPropValue("XPATH_PROCESSING_BLOCK"));
        waits.waitForProcessingToFinishWithPolling(processingLocator, 20, 200);
    }

    /**
     * Quick check if processing has finished without waiting.
     * @return true if processing is done or element doesn't exist
     */
    public boolean hasProcessingFinished() {
        By processingLocator = By.xpath(utils.getLocatorPropValue("XPATH_PROCESSING_BLOCK"));
        return waits.isProcessingFinished(processingLocator);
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

    public void iSeePageWithName(String pageName) {
        String xpath = String.format(utils.getLocatorPropValue("XPATH_SCREEN_TITLE"), pageName);
        waits.waitForElementVisibility(By.xpath(xpath));
        assertThat(driver.findElement(By.xpath(xpath)).getText()).contains(pageName);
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

    private WebElement getSubmenuByText(WebElement iterElement, String submenuText) {
        WebElement toReturn = null;
        try {
            toReturn = iterElement.findElement(By.xpath("./div/ul/li/span[text()='" + submenuText + "']/.."));
        } catch (org.openqa.selenium.NoSuchElementException e) {
            logger.info("No element: " + submenuText);
        }
        return toReturn;
    }

    private WebElement getLastLevelMenuItem(WebElement iterElement, String submenuText) {
        WebElement toReturn = null;
        try {
            toReturn = iterElement.findElement(By.xpath("./div/ul/li/a[text()='" + submenuText + "']"));
        } catch (org.openqa.selenium.NoSuchElementException e) {
            logger.info("No element: " + submenuText);
        }
        return toReturn;
    }

    @SuppressWarnings("unchecked")
    public MenuItemsSnapshot getMenuItemsSnapshot() {
        // Single JS invocation traverses the whole nav tree and returns two flat lists:
        //   result[0] – all submenu paths  (nodes with <span> children)
        //   result[1] – all leaf-item paths (nodes with <a>  children)
        // Each path is the full "A->B->C" string so hierarchy is preserved.
        String script =
                "function getPaths(el, prefix) {"
                + "  var subs = [], items = [];"
                + "  var lis = el.querySelectorAll(':scope > div > ul > li');"
                + "  lis.forEach(function(li) {"
                + "    var span = li.querySelector(':scope > span');"
                + "    var a    = li.querySelector(':scope > a');"
                + "    if (span) {"
                + "      var p = (prefix ? prefix + '->' : '') + span.textContent.trim();"
                + "      subs.push(p);"
                + "      var r = getPaths(li, p);"
                + "      subs  = subs.concat(r[0]);"
                + "      items = items.concat(r[1]);"
                + "    } else if (a) {"
                + "      items.push((prefix ? prefix + '->' : '') + a.textContent.trim());"
                + "    }"
                + "  });"
                + "  return [subs, items];"
                + "}"
                + "return getPaths(arguments[0], '');";

        List<List<String>> result = (List<List<String>>) ((JavascriptExecutor) driver).executeScript(script, navigationMenu);

        Set<String> submenusSet = new HashSet<>(result.get(0));
        Set<String> itemsSet    = new HashSet<>(result.get(1));

        logger.debug("[MenuItemsSnapshot] {} submenus, {} leaf items captured", submenusSet.size(), itemsSet.size());
        return new MenuItemsSnapshot(submenusSet, itemsSet);
    }
}