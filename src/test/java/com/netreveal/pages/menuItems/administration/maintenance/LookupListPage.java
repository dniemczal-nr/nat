package com.netreveal.pages.menuItems.administration.maintenance;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
//import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.NoSuchElementException;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.interactions.Actions;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.ExpectedConditions;
import org.openqa.selenium.support.ui.WebDriverWait;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Objects;
import java.util.Set;

public class LookupListPage extends CommonNetRevealPage<LookupListPage> {

    // region Locators / Elements

    @FindBy(xpath = "//span[contains(@id,'Lookup_Lookup_And_Code_Add')]/img")
    private WebElement addLookupTypeAndCodeButton;

    @FindBy(xpath = "//table[@id='EIM_Lookup_Type_List_listTable']")
    private WebElement lookupTypesTable;

    @FindBy(xpath = "//table[@id='EIM_Lookup_Type_List_listTable']/tbody/tr")
    private List<WebElement> lookupTypeRows;

    @FindBy(xpath = "//a[@id='EIM_Lookup_Type_List_sort0']")
    private WebElement sortByTypeLink;

    @FindBy(xpath = "//a[@id='EIM_Lookup_Type_List_sort1']")
    private WebElement sortByNoPerTypeLink;

    @FindBy(xpath = "//form[@name='gotoPageForm3259']//a[contains(@data-cspid,'GoToPreviousPage')]")
    private WebElement paginationPrevious;

    @FindBy(xpath = "//form[@name='gotoPageForm3259']//a[contains(@data-cspid,'GoToNextPage')]")
    private WebElement paginationNext;

    @FindBy(xpath = "//form[@name='gotoPageForm3259']//span[contains(@class,'currentPageNumber')]")
    private WebElement paginationCurrentPage;

    private static final By LOOKUP_COUNT_CELL = By.xpath(
            ".//td[contains(@class,'cell_EIM_Lookup_Count')]//span[contains(@class,'ab-text-field')]"
    );

    private static final By LOOKUP_TYPE_CELL = By.xpath(
            ".//td[contains(@class,'cell_EIM_Lookup_Type')]//span[contains(@class,'ab-text-field')]"
    );

    // XPath constants for table columns
    private static final String CODE_COLUMN_XPATH =
            ".//td[contains(@class,'cell_EIM_Lookup_Code')]//span[contains(@class,'ab-text-field')]";

    private static final String DESC_COLUMN_XPATH =
            ".//td[contains(@class,'cell_EIM_Lookup_Desc')]//span[contains(@class,'ab-text-field')]";

    private static final String ROW_XPATH =
            ".//tr[contains(@class,'ab-table-row') or contains(@class,'even') or contains(@class,'odd')]";

    private static final By PAGINATION_BUTTONS = By.cssSelector(
            "form[name='gotoPageForm3259'] a.btn.btn-tool"
    );

    private static final By LOOKUP_TYPE_CELL_CSS = By.cssSelector(
            "td.cell_EIM_Lookup_Type span.ab-value.ab-read-only.ab-text-field"
    );

    private static final String GOTO_PAGE_FORM_NAME = "gotoPageForm3259";

    // XPaths for Lookup List Table
    private static final By LOOKUP_TYPE_ROW_BY_CODE = By.xpath(
            "//table[contains(@id,'EIM_Lookup_Type_List_listTable')]/tbody/tr[.//td[contains(@class,'cell_EIM_Lookup_Code')]"
                    +
                    "//span[contains(@class,'ab-text-field') and normalize-space(text())='%s']]"
    );

    // endregion

    // region Factory

    public static LookupListPage initLookupListPage() {
        return new LookupListPage().get();
    }

    // endregion

    // region Basic actions

    public void clickAddLookupTypeAndCode() {
        addLookupTypeAndCodeButton.click();
    }

    public List<WebElement> getAllLookupTypeRows() {
        return lookupTypeRows;
    }

    public WebElement getRowByLookupTypeName(String typeName) {
        String normalizedTypeName = typeName == null ? "" : typeName.trim();
        String rowXpath = String.format(
                "//table[@id='EIM_Lookup_Type_List_listTable']/tbody/tr[.//td[contains(@class,'cell_EIM_Lookup_Type')]//span[contains(@class,'ab-text-field') and normalize-space(text())='%s']]",
                normalizedTypeName
        );
        List<WebElement> matches = driver.findElements(By.xpath(rowXpath));
        if (matches.isEmpty()) {
            throw new IllegalStateException("Lookup type row not found: " + typeName);
        }
        return matches.get(0);
    }

    public int getCountForLookupType(String typeName) {
        WebElement row = getRowByLookupTypeName(typeName);
        WebElement countCell = row.findElement(LOOKUP_COUNT_CELL);
        String text = countCell.getText().trim();
        return Integer.parseInt(text);
    }

    /**
     * Universal method to open a lookup type or code from either the lookup type table or the lookup details table.
     * Tries both tables and clicks the first match found.
     *
     * @param value lookup type name or code
     */
    public void openLookupType(String value) {
        // Try lookup type column in type table
        if (clickRowByValueUniversal(value, "type")) {
            return;
        }
        // Try lookup code column in details table
        if (clickRowByValueUniversal(value, "code")) {
            return;
        }
        // Try lookup description column in details table
        if (clickRowByValueUniversal(value, "desc")) {
            return;
        }
        throw new IllegalStateException("Could not find lookup type or code: " + value);
    }

    /**
     * Universal helper to click a row by value (type, code, or description) in either lookup type or lookup details table.
     *
     * @param value  value to search for
     * @param column type: 'type', 'code', or 'desc'
     * @return true if found and clicked, false otherwise
     */
    private boolean clickRowByValueUniversal(String value, String column) {
        final String xpath;

        if ("type".equalsIgnoreCase(column)) {
            xpath = String.format(
                    "//table[@id='EIM_Lookup_Type_List_listTable']/tbody/tr[.//td[contains(@class,'cell_EIM_Lookup_Type')]//span[contains(@class,'ab-text-field') and normalize-space(text())='%s']]//td[contains(@class,'cell_EIM_Lookup_Type')]/a",
                    value
            );
        } else if ("code".equalsIgnoreCase(column)) {
            xpath = String.format(
                    "//table[@id='EIM_Lookup_Type_List_listTable']/tbody/tr[.//td[contains(@class,'cell_EIM_Lookup_Code')]//span[contains(@class,'ab-text-field') and normalize-space(text())='%s']]//td[contains(@class,'cell_EIM_Lookup_Code')]/a",
                    value
            );
        } else if ("desc".equalsIgnoreCase(column)) {
            xpath = String.format(
                    "//table[@id='EIM_Lookup_List_listTable']/tbody/tr[.//td[contains(@class,'cell_EIM_Lookup_Desc')]//span[contains(@class,'ab-text-field') and normalize-space(text())='%s']]//td[contains(@class,'cell_EIM_Lookup_Desc')]/a",
                    value
            );
        } else {
            throw new IllegalArgumentException("Unknown column: " + column);
        }

        List<WebElement> links = driver.findElements(By.xpath(xpath));
        if (!links.isEmpty()) {
            links.get(0).click();
            return true;
        }
        return false;
    }

    public void sortByType() {
        sortByTypeLink.click();
    }

    public void sortByNoPerType() {
        sortByNoPerTypeLink.click();
    }

    public void goToNextPage() {
        paginationNext.click();
    }

    public void goToPreviousPage() {
        paginationPrevious.click();
    }

    public void goToPage(int pageNumber) {
        String pageXpath =
                "//form[@name='" + GOTO_PAGE_FORM_NAME + "']//a[@class=' btn btn-tool' and normalize-space(text())='"
                        +
                        pageNumber
                        +
                        "']";
        driver.findElement(By.xpath(pageXpath)).click();
    }

    public String getCurrentPageNumber() {
        return paginationCurrentPage.getText().trim();
    }

    // endregion

    // region Cross-page lookup type search

    /**
     * Tries to find the row for the given lookup type name across all pages.
     * Returns the WebElement if found, or null if not found on any page.
     * Will restore the original page if not found.
     */
    public WebElement findRowByLookupTypeNameAcrossPages(String typeName) {
        String originalPage = getCurrentPageNumber();
        WebElement found;
        boolean looped = false;

        do {
            try {
                found = getRowByLookupTypeName(typeName);
                if (found != null) {
                    return found;
                }
            } catch (Exception ignored) {
                // Intentionally ignored to preserve existing behavior
            }

            String currentPage = getCurrentPageNumber();

            try {
                goToNextPage();
                // Optional: explicit wait for page load could be added here
            } catch (Exception e) {
                break;
            }

            String newPage = getCurrentPageNumber();
            if (newPage.equals(originalPage) || newPage.equals(currentPage)) {
                looped = true;
            }
        }
        while (!looped);

        restoreOriginalPageSilently(originalPage);
        return null;
    }

    /**
     * Returns true if the lookup type is present on any page, false otherwise.
     * Uses Waits for waits after page navigation.
     */
    public boolean isLookupTypePresentAcrossPages(String typeName) {
        Waits waits = new Waits();
        Set<String> visitedPages = new HashSet<>();

        String currentPage = getCurrentPageNumber();
        visitedPages.add(currentPage);

        while (true) {
            if (isLookupTypePresentOnCurrentPage(typeName)) {
                return true;
            }

            boolean nextPageClicked = clickNextUnvisitedPageButton(visitedPages, waits);
            if (!nextPageClicked) {
                break;
            }
        }

        return false;
    }

    /**
     * Returns all lookup types from all pages (for debug/logging).
     */
    public List<String> getAllLookupTypesAcrossPages() {
        Waits waits = new Waits();
        Set<String> visitedPages = new HashSet<>();
        List<String> allTypes = new ArrayList<>();

        String currentPage = getCurrentPageNumber();
        visitedPages.add(currentPage);

        while (true) {
            collectLookupTypesFromCurrentPage(allTypes);

            boolean nextPageClicked = clickNextUnvisitedPageButton(visitedPages, waits);
            if (!nextPageClicked) {
                break;
            }
        }

        return allTypes;
    }

    // endregion

    // region Header / lookup list

    public String getLookupHeaderText() {
        WebElement headerLink = driver.findElement(By.id("EIM_Lookup_Listtab"));
        return headerLink.getText().trim();
    }

    /**
     * Universal helper to get all code-description pairs from the lookup table.
     */
    public List<Pair> getAllCodeDescriptionPairs() {
        List<Pair> pairs = new ArrayList<>();
        List<WebElement> rows = driver.findElements(By.xpath(ROW_XPATH));

        for (WebElement row : rows) {
            String code = "";
            String desc = "";

            try {
                WebElement codeElem = row.findElement(By.xpath(CODE_COLUMN_XPATH));
                code = codeElem.getText().trim();
            } catch (Exception ignored) {
                // Intentionally ignored to preserve existing behavior
            }

            try {
                WebElement descElem = row.findElement(By.xpath(DESC_COLUMN_XPATH));
                desc = descElem.getText().trim();
            } catch (Exception ignored) {
                // Intentionally ignored to preserve existing behavior
            }

            if (!code.isEmpty() && !desc.isEmpty()) {
                pairs.add(new Pair(code, desc));
            }
        }

        return pairs;
    }

    // endregion

    // region Helper methods (private, no external behavior change)

    private void restoreOriginalPageSilently(String originalPage) {
        try {
            int origPageNum = Integer.parseInt(originalPage);
            goToPage(origPageNum);
        } catch (Exception ignored) {
            // Intentionally ignored to preserve existing behavior
        }
    }

    private boolean isLookupTypePresentOnCurrentPage(String typeName) {
        String expected = typeName == null ? "" : typeName.trim();

        for (WebElement row : getAllLookupTypeRows()) {
            try {
                WebElement typeCell = row.findElement(LOOKUP_TYPE_CELL_CSS);
                String actualType = typeCell.getText().trim();
                if (actualType.equalsIgnoreCase(expected)) {
                    return true;
                }
            } catch (Exception ignored) {
                // Intentionally ignored to preserve existing behavior
            }
        }

        return false;
    }

    private void collectLookupTypesFromCurrentPage(List<String> accumulator) {
        for (WebElement row : getAllLookupTypeRows()) {
            try {
                WebElement typeCell = row.findElement(LOOKUP_TYPE_CELL_CSS);
                String actualType = typeCell.getText().trim();
                accumulator.add(actualType);
            } catch (Exception ignored) {
                // Intentionally ignored to preserve existing behavior
            }
        }
    }

    private boolean clickNextUnvisitedPageButton(Set<String> visitedPages, Waits waits) {
        List<WebElement> pageButtons = driver.findElements(PAGINATION_BUTTONS);
        boolean nextPageClicked = false;

        for (WebElement pageBtn : pageButtons) {
            String pageNum = pageBtn.getText().trim();

            if (!visitedPages.contains(pageNum)) {
                try {
                    pageBtn.click();
                    waits.waitForSeconds("1");
                    visitedPages.add(pageNum);
                    nextPageClicked = true;
                    break;
                } catch (Exception ignored) {
                    // Intentionally ignored to preserve existing behavior
                }
            }
        }

        return nextPageClicked;
    }

    // endregion

    // region Context menu actions

    /**
     * Clicks the context menu action (e.g. "Delete Lookup" or "Edit Lookup") for the currently open lookup row.
     *
     * @param actionName Visible text of the action to click (e.g. "Delete Lookup", "Edit Lookup")
     */
    public void clickContextMenuAction(String actionName) {
        // Try any visible per-row menus first
        List<WebElement> visibleMenus = driver.findElements(By.cssSelector("ul.ab-column-options"));
        for (WebElement m : visibleMenus) {
            try {
                if (!m.isDisplayed()) {
                    continue;
                }
                List<WebElement> actionLinks = m.findElements(By.xpath(".//a[normalize-space(text())='" + actionName + "']"));
                if (!actionLinks.isEmpty()) {
                    try {
                        actionLinks.get(0).click();
                        return;
                    } catch (Exception e) {
                        ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", actionLinks.get(0));
                        return;
                    }
                }
            } catch (Exception ignored) {
                // continue searching
            }
        }

        // Try first-row menu (useful when tests operate on first element)
        try {
            clickContextMenuActionForFirstRow(actionName);
            return;
        } catch (Exception ignored) {
            // fall through to scanning icons
        }

        // Try hovering/clicking any info icon and look for the action
        List<WebElement> infoIcons = driver.findElements(By.cssSelector("span.cs-icon.cs-icon-info"));
        for (WebElement icon : infoIcons) {
            try {
                if (!icon.isDisplayed()) {
                    continue;
                }

                WebElement opener = null;
                try {
                    opener = icon.findElement(By.xpath("ancestor::a[1]"));
                } catch (Exception ignored) {
                }

                if (opener == null) {
                    opener = icon;
                }

                hoverAndClickContextMenuAction(opener, actionName);
                return;
            } catch (Exception ignored) {
                // try next icon
            }
        }

        // Fallback: direct anchor anywhere
        List<WebElement> direct = driver.findElements(By.xpath("//a[normalize-space(text())='" + actionName + "']"));
        if (!direct.isEmpty()) {
            try {
                direct.get(0).click();
                return;
            } catch (Exception e) {
                ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", direct.get(0));
                return;
            }
        }

        throw new IllegalStateException("Action '" + actionName + "' not found in any context menu");
    }

    /**
     * Clicks a context menu action (e.g. "Edit Lookup" or "Delete Lookup") for a given code in the lookup list.
     *
     * @param code       The code of the lookup row (e.g., "CFR0001").
     * @param actionText The visible text of the action to click (e.g., "Edit Lookup").
     */
    public void clickContextMenuActionForCode(String code, String actionText) {
        String rowXpath = String.format(
                "//table[contains(@id,'EIM_Lookup_List_listTable') or contains(@id,'EIM_Lookup_Type_List_listTable')]/tbody/tr[.//td[contains(@class,'cell_EIM_Lookup_Code')]//span[contains(@class,'ab-text-field') and normalize-space(text())='%s']]",
                code
        );

        WebElement row = driver.findElement(By.xpath(rowXpath));

        // Preferred opener: per-row UL with id starting with 'link_' -> li > span (info icon)
        WebElement opener = null;
        try {
            opener = row.findElement(By.cssSelector("td:first-child ul[id^='link_'] > li > span.cs-icon.cs-icon-info"));
        } catch (Exception ignored) {
        }

        // Fallback: anchor wrapping icon
        if (opener == null) {
            try {
                opener = row.findElement(By.xpath(".//a[.//span[contains(@class,'cs-icon-info')]]"));
            } catch (Exception ignored) {
            }
        }

        // Fallback: direct span icon
        if (opener == null) {
            try {
                opener = row.findElement(By.cssSelector("span.cs-icon.cs-icon-info"));
            } catch (Exception ignored) {
            }
        }

        if (opener == null) {
            throw new IllegalStateException("Could not find info/menu opener for code: " + code);
        }

        // Use helper to reveal menu and click the action
        hoverAndClickContextMenuAction(opener, actionText);
    }

    /**
     * Hover over a trigger element (anchor or icon) to reveal the context menu then click the requested action.
     * This helper retries and falls back to JS click in case normal click doesn't work.
     */
    private void hoverAndClickContextMenuAction(WebElement trigger, String actionText) {
        Actions actions = new Actions(driver);
        WebDriverWait wait = new WebDriverWait(driver, 8);

        try {
            actions.moveToElement(trigger).perform();
        } catch (Exception ignored) {
        }

        // Some UIs require clicking the trigger to open the menu
        try {
            try {
                trigger.click();
            } catch (Exception e) {
                ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", trigger);
            }
        } catch (Exception ignored) {
        }

        // Wait briefly for menu/action to appear
        try {
            wait.until(ExpectedConditions.or(
                    ExpectedConditions.visibilityOfElementLocated(By.cssSelector("ul.ab-column-options")),
                    ExpectedConditions.presenceOfElementLocated(By.xpath("//a[normalize-space(text())='" + actionText + "']"))
            ));
        } catch (Exception ignored) {
        }

        // 1) Try per-row nested UL (under the same link_ UL) first
        try {
            WebElement parentUl = null;
            try {
                parentUl = trigger.findElement(By.xpath("ancestor::ul[starts-with(@id,'link_')][1]"));
            } catch (Exception ignored) {
            }

            if (parentUl != null) {
                try {
                    WebElement nested = parentUl.findElement(By.cssSelector("li > ul"));
                    List<WebElement> actionLinks = nested.findElements(By.xpath(".//a[normalize-space(text())='" + actionText + "']"));
                    if (!actionLinks.isEmpty()) {
                        try {
                            actionLinks.get(0).click();
                            return;
                        } catch (Exception e) {
                            ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", actionLinks.get(0));
                            return;
                        }
                    }
                } catch (Exception ignored) {
                }
            }
        } catch (Exception ignored) {
        }

        // 2) Try any visible global per-row menu
        List<WebElement> menus = driver.findElements(By.cssSelector("ul.ab-column-options"));
        for (WebElement menu : menus) {
            try {
                if (!menu.isDisplayed()) {
                    continue;
                }
                List<WebElement> links = menu.findElements(By.xpath(".//a[normalize-space(text())='" + actionText + "']"));
                if (!links.isEmpty()) {
                    try {
                        links.get(0).click();
                        return;
                    } catch (Exception e) {
                        ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", links.get(0));
                        return;
                    }
                }
            } catch (Exception ignored) {
            }
        }

        // 3) Last resort: any direct anchor
        List<WebElement> direct = driver.findElements(By.xpath("//a[normalize-space(text())='" + actionText + "']"));
        if (!direct.isEmpty()) {
            try {
                direct.get(0).click();
                return;
            } catch (Exception e) {
                ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", direct.get(0));
                return;
            }
        }

        throw new IllegalStateException("Context menu not found or could not open action '" + actionText + "'");
    }

    /**
     * Clicks a context menu action (e.g. "Edit Lookup" or "Delete Lookup") for the first row
     * in the visible lookup list. This is useful for tests that should operate on the first
     * element regardless of its code/value.
     *
     * @param actionName visible text of the action to click (e.g. "Edit Lookup")
     */
    public void clickContextMenuActionForFirstRow(String actionName) {
        WebElement row = null;
        List<WebElement> candidateRows = driver.findElements(By.xpath("//table[@id='EIM_Lookup_List_listTable']/tbody/tr"));
        if (candidateRows == null || candidateRows.isEmpty()) {
            candidateRows = driver.findElements(By.xpath("//table[@id='EIM_Lookup_Type_List_listTable']/tbody/tr"));
        }

        if (candidateRows != null && !candidateRows.isEmpty()) {
            row = candidateRows.get(0);
        }

        if (row == null) {
            throw new IllegalStateException("No lookup rows found to open context menu on");
        }

        WebElement opener = null;
        try {
            opener = row.findElement(By.cssSelector("td:first-child ul[id^='link_'] > li > span.cs-icon.cs-icon-info"));
        } catch (Exception ignored) {
        }

        if (opener == null) {
            try {
                opener = row.findElement(By.xpath(".//a[.//span[contains(@class,'cs-icon-info')]]"));
            } catch (Exception ignored) {
            }
        }

        if (opener == null) {
            try {
                opener = row.findElement(By.cssSelector("span.cs-icon.cs-icon-info"));
            } catch (Exception ignored) {
            }
        }

        if (opener == null) {
            throw new IllegalStateException("Could not locate a context-menu opener element for first row");
        }

        hoverAndClickContextMenuAction(opener, actionName);
    }

    // endregion

    // region Pair value object

    // Helper to normalize code/description for comparison
    public static String normalize(String s) {
        if (s == null) {
            return "";
        }

        return s.trim()
                .replaceAll("\\s+", " ")      // single spaces
                .replaceAll("\\s*-\\s*", "-") // remove spaces around '-'
                .replaceAll("\\s*\\+\\s*", "+") // remove spaces around '+'
                .replaceAll(",", "")
                .replaceAll("months", "months")
                .replaceAll("years", "years")
                .replaceAll("\\s", "")       // remove all spaces
                .toLowerCase();
    }

    public static class Pair {
        public final String code;
        public final String description;

        public Pair(String code, String description) {
            this.code = code;
            this.description = description;
        }

        @Override
        public boolean equals(Object o) {
            if (this == o) {
                return true;
            }
            if (o == null || getClass() != o.getClass()) {
                return false;
            }
            Pair pair = (Pair) o;
            return normalize(code).equals(normalize(pair.code))
                    && normalize(description).equals(normalize(pair.description));
        }

        @Override
        public int hashCode() {
            return Objects.hash(normalize(code), normalize(description));
        }

        @Override
        public String toString() {
            return "[" + code + "] | [" + description + "]";
        }
    }

    // endregion

    /**
     * Universal method to click a row by value (code or description) in either lookup type or lookup details table.
     *
     * @param value     value to search for (code or description)
     * @param tableType "type" for lookup type table, "details" for lookup details table
     */
    public void clickRowByValue(String value, String tableType) {
        final String xpath;

        if ("type".equalsIgnoreCase(tableType)) {
            xpath =
                    "//table[@id='EIM_Lookup_Type_List_listTable']/tbody/tr[.//td[contains(@class,'cell_EIM_Lookup_Type')]"
                            +
                            "//span[contains(@class,'ab-text-field') and normalize-space(text())='" + value + "']]";
        } else if ("details".equalsIgnoreCase(tableType)) {
            xpath =
                    "//table[@id='EIM_Lookup_List_listTable']/tbody/tr[.//td[contains(@class,'cell_EIM_Lookup_Code')]"
                            +
                            "//span[contains(@class,'ab-text-field') and normalize-space(text())='" + value + "']"
                            +
                            " or .//td[contains(@class,'cell_EIM_Lookup_Desc')]//span[contains(@class,'ab-text-field') and normalize-space(text())='"
                            +
                            value
                            +
                            "']]";
        } else {
            throw new IllegalArgumentException("Unknown tableType: " + tableType);
        }

        WebElement row = driver.findElement(By.xpath(xpath));
        row.click();
    }

    // new helper to click Save/Submit button on lookup edit screen
    public void clickSaveButton() {
        // try id 'save' first, then data-cspid, then button text
        clickButtonByVisibleSpanText("Submit");
    }

    // Overloaded variant: click a button by the visible span text (e.g. "Submit", "Save", "Delete")
    public void clickSaveButton(String visibleSpanText) {
        clickButtonByVisibleSpanText(visibleSpanText);
    }

    // Generic helper to click an anchor/button which contains a span with the given visible text
    public void clickButtonByVisibleSpanText(String visibleSpanText) {
        if (visibleSpanText == null) {
            throw new IllegalArgumentException("visibleSpanText must not be null");
        }

        String text = visibleSpanText.trim();

        List<By> candidates = List.of(
                By.id("save"),
                By.cssSelector("a[data-cspid*='save_EIM_Lookup_Edit']"),
                By.xpath(String.format("//a[.//span[normalize-space(text())='%s'] or normalize-space(.)='%s']", text, text)),
                By.xpath(String.format("//span[normalize-space(text())='%s']/ancestor::a[1]", text))
        );

        for (By b : candidates) {
            try {
                List<WebElement> els = driver.findElements(b);
                if (!els.isEmpty()) {
                    WebElement el = els.get(0);
                    try {
                        el.click();
                        return;
                    } catch (Exception e) {
                        ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", el);
                        return;
                    }
                }
            } catch (Exception ignored) {
            }
        }

        // As ultimate fallback, try matching by span text anywhere
        List<WebElement> spans = driver.findElements(By.xpath(String.format("//span[normalize-space(text())='%s']", text)));
        for (WebElement span : spans) {
            try {
                WebElement a = null;
                try {
                    a = span.findElement(By.xpath("ancestor::a[1]"));
                } catch (Exception ignored) {
                }

                if (a != null) {
                    try {
                        a.click();
                        return;
                    } catch (Exception e) {
                        ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", a);
                        return;
                    }
                }
            } catch (Exception ignored) {
            }
        }

        throw new IllegalStateException("Button with span text '" + text + "' not found on lookup edit screen");
    }

    // generic action-button click helper
    public void clickActionButton(String visibleSpanText) {
        if (visibleSpanText == null) {
            throw new IllegalArgumentException("visibleSpanText must not be null");
        }

        String text = visibleSpanText.trim();

        // Try ID first, then data-cspid, then button text
        List<By> candidates = List.of(
                By.id("save"),
                By.cssSelector("a[data-cspid*='save_EIM_Lookup_Edit']"),
                By.xpath(String.format("//a[.//span[normalize-space(text())='%s'] or normalize-space(.)='%s']", text, text)),
                By.xpath(String.format("//span[normalize-space(text())='%s']/ancestor::a[1]", text))
        );

        for (By b : candidates) {
            try {
                List<WebElement> els = driver.findElements(b);
                if (!els.isEmpty()) {
                    WebElement el = els.get(0);
                    try {
                        el.click();
                        return;
                    } catch (Exception e) {
                        ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", el);
                        return;
                    }
                }
            } catch (Exception ignored) {
            }
        }

        // As ultimate fallback, try matching by span text anywhere
        List<WebElement> spans = driver.findElements(By.xpath(String.format("//span[normalize-space(text())='%s']", text)));
        for (WebElement span : spans) {
            try {
                WebElement a = null;
                try {
                    a = span.findElement(By.xpath("ancestor::a[1]"));
                } catch (Exception ignored) {
                }

                if (a != null) {
                    try {
                        a.click();
                        return;
                    } catch (Exception e) {
                        ((org.openqa.selenium.JavascriptExecutor) driver).executeScript("arguments[0].click();", a);
                        return;
                    }
                }
            } catch (Exception ignored) {
            }
        }

        throw new IllegalStateException("Button with span text '" + text + "' not found");
    }

    /**
     * Clicks a button on the lookup edit screen by its visible label.
     * Supports buttons like "Submit", "Delete", "Add Lookup Type and Code".
     * Throws IllegalStateException if not found.
     */
    public void clickButtonOnLookupEditScreen(String buttonLabel) {
        // Try to find <a> or <span> with the label
        WebElement button = null;
        try {
            // Try <a> with span containing label
            button = driver.findElement(By.xpath(
                "//a[.//span[contains(., '" + buttonLabel + "')]]"
            ));
        } catch (NoSuchElementException e) {
            try {
                // Try <span> directly
                button = driver.findElement(By.xpath(
                    "//span[contains(., '" + buttonLabel + "')]"
                ));
            } catch (NoSuchElementException ex) {
                throw new IllegalStateException("Button with label '" + buttonLabel + "' not found on lookup edit screen");
            }
        }
        button.click();
    }

    public void iClickButtonOnLookupEditScreen(String buttonName) {
        LookupListPage lookupListPage = LookupListPage.initLookupListPage();
        switch (buttonName.toLowerCase()) {
            case "submit":
                lookupListPage.clickSaveButton();
                break;
            case "delete":
                lookupListPage.clickDeleteButton();
                break;
            default:
                throw new IllegalArgumentException("Button with name " + buttonName + " is not supported.");
        }
    }

    public void clickDeleteButton() {
        clickButtonByVisibleSpanText("Delete");
    }
}
