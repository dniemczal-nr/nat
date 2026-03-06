package com.netreveal.pages.menuItems.myWork.myAlerts;

import com.netreveal.pages.CommonNetRevealPage;
import com.netreveal.support.SimpleSupport;
import com.netreveal.support.pages.MyAlerts;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.Keys;
import org.openqa.selenium.WebElement;
import org.openqa.selenium.support.FindBy;
import org.openqa.selenium.support.ui.Select;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Consumer;

public class MyAlertsPage extends CommonNetRevealPage<MyAlertsPage> {
    public static MyAlertsPage initMyAlertsPage() {
        return new MyAlertsPage().get();
    }

    @FindBy(xpath = "//*[@class='ab-icon ab-icon-add-remove-columns']")
    private WebElement plusMinusColumns;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'CUSTOMER_NAME')]/a)[1]")
    private WebElement firstMainCustomerName;

    @FindBy(xpath = "(//td[contains(@class,'RELATED_CASE')]//img)[1]")
    private WebElement firstRelatedCase;

    @FindBy(xpath = "//div[contains(@id,'Search')]//span[contains(@class,'minMax')]")
    private WebElement searchMyAlertsExpandArrow;

    @FindBy(xpath = "(//td[contains(@class,'CASE_NAME')])[1]")
    private WebElement firstCaseNameInAlertRow;


    @FindBy(xpath = "(//td[contains(@class,'RelatedCases_Link')]//img)[1]")
    private WebElement firstLinkCaseButtonInRelatedCasesPopup;

    @FindBy(xpath = "(//td[contains(@class,'RelatedCases_CaseName')])[1]")
    private WebElement firstCaseNameInRelatedCasesPopup;

    @FindBy(xpath = "//span[contains(@class,'hange') and contains(@class,'iew')]//parent::a")
    private WebElement changeOrResetViewDropdown;

    @FindBy(xpath = "(//a[contains(@class,'eset') and contains(@class,'utton')])[1]")
    private WebElement resetResultViewButton;

    @FindBy(xpath = "//select[contains(@id,'ORGUNIT_ID')]")
    private WebElement organizationUnitDropDown;

    @FindBy(xpath = "//span[contains(@id,'clear')]")
    private WebElement clearButton;

    @FindBy(xpath = "//a[contains(@id,'clear')]")
    private WebElement clearButtonAnchor;

    @FindBy(xpath = "//a[contains(@class,'resetSettingsButton')]")
    private WebElement resetToDefaultViewButton;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_processing')]")
    private WebElement processingField;

    @FindBy(xpath = "//div[contains(@id,'interactiveListTable_wrapper')]")
    private WebElement alertsSearchResultsTable;

    @FindBy(xpath = "//a[@data-cspid='Search_SNB_WLM_MyAlertsSearch_right_bottom']")
    private WebElement searchButton;

    @FindBy(xpath = "//a[contains(@class,'minMaxButton')]")
    private WebElement minMaxButton;

    //@FindBy(xpath = "//input[contains(@id,'MyAlertsIDentifier')]")
    //private WebElement searchAlertId;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_MyAlertsSearch__WLM_AlertsSearch_AlertID')]")
    private WebElement searchAlertId;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_MyAlertsSearch__WLM_AlertsSearch_MessageID')]")
    private WebElement messageId;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_MyAlertsSearch__SNB_WLM_Unique_Message_Reference')]")
    private WebElement uniqueMessageReferenceInput;




    @FindBy(xpath = "//input[contains(@name,'CREATION_TIMESTAMP_FROM')]")
    private WebElement createdBetweenFrom;

    @FindBy(xpath = "//select[contains(@name,'SNB_INFORMATION_REQUESTED_FLAG')]")
    private WebElement informationRequested;

    @FindBy(xpath = "(//td[contains(concat('',normalize-space(@class),' '),'ALERT_IDENTIFIER')]/a)[1]")
    private WebElement firstAvailableAlert;

    @FindBy(xpath = "//select[contains(@id,'DOMAIN_ID')]")
    private WebElement typeSubTypeDropDown;

    @FindBy(xpath = "//input[contains(@name,'CASE_NAME')]")
    private WebElement caseNameFieldInLinkedToSection;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_CustomerRiskRate')]")
    private WebElement customerRiskRateFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_BranchName')]")
    private WebElement branchFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_MyAlertList_EmployeeName')]")
    private WebElement relationshipManagerFilterCell;

    @FindBy(xpath = "//td[contains(@id,'interactiveListTable_EIM_CaseStatus')]/span/input")
    private WebElement caseStatusFilterCell;

    @FindBy(xpath = "//td[contains(@id,'interactiveListTable_EIM_CaseStatus')]/span/button")
    private WebElement caseStatusFilterArrowToDropdown;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_CaseReason')]")
    private WebElement caseReasonFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_PepFlag')]")
    private WebElement pepFilterCell;

    @FindBy(xpath = "//input[contains(@id,'interactiveListTable_EIM_RcaFlag')]")
    private WebElement rcaFilterCell;

    @FindBy(xpath = "//select[contains(@id,'SOURCE_SYSTEM')]")
    private WebElement alertSourceDropDown;

    @FindBy(id = "SNB_WLM_MyAlertsSearch__WLM_AlertsSearch_CreatedBetween__FROM")
    private WebElement dateFrom;

    @FindBy(xpath = "//input[contains(@id, 'CreatedBetween__FROM')]")
    private WebElement createdBetweenFromInput;

    @FindBy(xpath = "//select[contains(@id,'ACTIVE_FLAG')]")
    private WebElement activeFlag;

    @FindBy(id = "WLM_MyAlertsSearch_Status_tokenised_dropdown_SNB_WLM_MyAlertsSearch")
    private WebElement alertStatus;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignedTo')]")
    private WebElement assignedToField;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_AlertsSearch__WLM_AlertsSearch_AssignedBy')]")
    private WebElement assignedByField;

    @FindBy(xpath = "//input[contains(@name, 'SOURCE_REF_ID')]")
    private WebElement linkedSubjectRefIdInput;

    @FindBy(xpath = "//div[contains(@id,'Assignment')]//label[contains(text(),'Unassigned')]")
    private WebElement unassignedRadioButton;

    @FindBy(xpath = "//div[contains(@id,'Assignment')]//label[contains(text(),'Assigned')]")
    private WebElement assignedRadioButton;

    @FindBy(xpath = "//div[contains(@id,'Assignment')]//label[contains(text(),'All')]")
    private WebElement allRadioButton;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_MyAlertsSearch__SNB_WLM_Transaction_Reference_20')]")
    private WebElement transactionReference20;

    @FindBy(xpath = "//input[contains(@id,'SNB_WLM_MyAlertsSearch__SNB_WLM_Transaction_Reference_21')]")
    private WebElement transactionReference21;

    @FindBy(xpath = "//select[contains(@id,'SNB_WLM_MyAlertsSearch__AT_TXN_DIRECTION')]")
    private WebElement txnDirectionDropDown;

    @FindBy(id = "SNB_WLM_AlertsSearch__WLM_MyAlertsSearch_CreatedBetween__TO")
    private WebElement dateTo;

    @FindBy(xpath = "//select[contains(@id,'SNB_WLM_MyAlertsSearch__AT_DATASOURCE_ID')]")
    private WebElement dataSourceDropDown;

    @FindBy(xpath = "//select[contains(@id,'SNB_MyWLM_AlertsSearch__REASON_GROUP_DEF_ID')]")
    private WebElement detectionCheckDropDown;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_WLM_Txn_Amount__FROM')]")
    private WebElement amountBetween;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_WLM_Requester_Account')]")
    private WebElement requesterAccountNumberIban;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_WLM_Requester_Name')]")
    private WebElement requesterName;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_WLM_Sender_BIC')]")
    private WebElement senderBic;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_WLM_Third_Party_BIC')]")
    private WebElement thirdpartyBic;

    @FindBy(xpath = "//select[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_FOLLOW_UP_FLAG')]")
    private WebElement followUp;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_WLM_Txn_Value_Date__FROM')]")
    private WebElement valueDate;

    @FindBy(xpath = "//select[contains(@id, 'SNB_WLM_MyAlertsSearch__AT_TXN_CURRENCY')]")
    private WebElement currencyValue;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_WLM_Receiver_Account')]")
    private WebElement receiverAccountNumberIban;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_WLM_Receiver_Name')]")
    private WebElement receiverName;

    @FindBy(xpath = "//input[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_WLM_Receiver_BIC')]")
    private WebElement receiverBic;

    @FindBy(xpath = "//select[contains(@id, 'SNB_WLM_MyAlertsSearch__SNB_PRIORITY_FLAG')]")
    private WebElement priorityField;

    // Panel labels for optimized expansion
    @FindBy(xpath = "//a[contains(@id,'SNB_WLM_AlertsSearch__WLM_AlertsSearch_LinkedTo_Static')]")
    private WebElement linkedToLabel;

    @FindBy(xpath = "//a[contains(@id,'SNB_WLM_AlertsSearch__WLM_AlertsSearch_SupplementaryAttr_Static')]")
    private WebElement supplementaryAttributesLabel;

    @FindBy(xpath = "//a[contains(@id,'SNB_WLM_AlertsSearch__SNB_Attributes_Static')]")
    private WebElement snbAttributesLabel;

    /**
     * Ensures the My Alerts search panel is fully open and ready for interaction,
     * regardless of what state previous tests may have left it in.
     * This method is idempotent - calling it multiple times is safe.
     *
     * <p>Steps:
     * 1. Wait for any pending processing to finish.
     * 2. Expand the main "Search My Alerts" collapsible section if collapsed.
     * 3. Expand all sub-panels (Core Attributes, Linked To, Supplementary Attributes, SNB Attributes).
     * 4. Click "Reset to Default View" on the results table (resets column selection, sort, ordering, sizing).
     * 5. Click "Clear" on the search form (removes all search criteria values).
     *
     * <p>Steps 4 and 5 MUST happen AFTER panels are expanded (so buttons are visible and clickable)
     * but BEFORE filling new search criteria.
     */
    public void ensureSearchPanelReady() {
        System.out.println("DEBUG: ensureSearchPanelReady - START");
        final long startTime = System.nanoTime();

        // 1. Wait for any leftover processing from previous test actions
        try {
            waits.waitForProcessingToFinish(processingTable);
        } catch (Exception e) {
            System.out.println("DEBUG: ensureSearchPanelReady - processing wait skipped: " + e.getMessage());
        }

        // 2. Expand the main Search My Alerts section
        ensureMainSearchSectionExpanded();

        // 3. Expand all sub-panels
        ensureSubPanelsExpanded();

        // 4. Click "Reset to Default View" on results table (discards column selection, sort & ordering)
        clickResetToDefaultView();

        // 5. Click "Clear" on the search form (removes all stale search criteria)
        clickClearSearchForm();

        // 6. Re-expand panels after Clear (Clear button can collapse the search section)
        System.out.println("DEBUG: ensureSearchPanelReady - re-expanding panels after Clear");
        ensureMainSearchSectionExpanded();
        ensureSubPanelsExpanded();

        long endTime = System.nanoTime();
        System.out.println("DEBUG: ensureSearchPanelReady - DONE in " + ((endTime - startTime) / 1_000_000) + " ms");
    }

    /**
     * Ensures the main collapsible search section is expanded.
     * The section defaults to collapsed (class contains "collapsed" on the minMaxButton span).
     * If it's already expanded, this is a no-op.
     */
    private void ensureMainSearchSectionExpanded() {
        String mainButtonXpath = "//*[@id='outerSectionSNB_WLM_MyAlertsSearch']/div[1]/span[contains(@class,'minMaxButton')]";
        int maxAttempts = 3;
        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            try {
                WebElement mainButton = driver.findElement(By.xpath(mainButtonXpath));
                String cls = mainButton.getAttribute("class");
                System.out.println("DEBUG: ensureMainSearchSectionExpanded - attempt " + attempt + ", class: " + cls);

                if (cls != null && cls.contains("collapsed")) {
                    System.out.println("DEBUG: Main search section is collapsed, expanding...");
                    try {
                        mainButton.click();
                    } catch (Exception clickEx) {
                        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", mainButton);
                    }
                    // Wait for the CSS transition / DOM update
                    try {
                        Thread.sleep(500);
                    } catch (InterruptedException ie) {
                        Thread.currentThread().interrupt();
                    }

                    // Verify it expanded
                    mainButton = driver.findElement(By.xpath(mainButtonXpath));
                    String newCls = mainButton.getAttribute("class");
                    if (newCls != null && !newCls.contains("collapsed")) {
                        System.out.println("DEBUG: Main search section expanded successfully");
                        break;
                    } else {
                        System.out.println("DEBUG: Main search section still collapsed after click, retrying...");
                    }
                } else {
                    System.out.println("DEBUG: Main search section already expanded");
                    break;
                }
            } catch (org.openqa.selenium.NoSuchElementException e) {
                System.out.println("DEBUG: Main section button not found (attempt " + attempt + "): " + e.getMessage());
                // Try alternative - the section might be using a different structure
                try {
                    expandSearchMyAlertsSection();
                    break;
                } catch (Exception fallbackEx) {
                    System.out.println("DEBUG: Fallback expandSearchMyAlertsSection also failed: " + fallbackEx.getMessage());
                }
            } catch (Exception e) {
                System.out.println("DEBUG: ensureMainSearchSectionExpanded error (attempt " + attempt + "): " + e.getMessage());
                try {
                    Thread.sleep(300);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        }
    }

    /**
     * Expands all sub-panels inside the search form.
     * Default states from clean HTML:
     *   - Core Attributes (WLM_AlertsSearch_CoreAttr_Static) -&gt; expanded by default
     *   - Linked To (WLM_AlertsSearch_LinkedTo_Static) -&gt; collapsed by default
     *   - Supplementary Attributes (WLM_AlertsSearch_SupplementaryAttr_Static) -&gt; collapsed by default
     *   - SNB Attributes (SNB_Attributes_Static) -&gt; collapsed by default (if present)
     */
    private void ensureSubPanelsExpanded() {
        String[] panelIds = {
                "WLM_AlertsSearch_CoreAttr_Static",
                "WLM_AlertsSearch_LinkedTo_Static",
                "WLM_AlertsSearch_SupplementaryAttr_Static"
        };

        for (String panelId : panelIds) {
            int maxAttempts = 3;
            for (int attempt = 1; attempt <= maxAttempts; attempt++) {
                try {
                    // Wait a bit for the panel to be present in DOM (Clear button may cause DOM rebuild)
                    if (attempt > 1) {
                        try {
                            Thread.sleep(500);
                        } catch (InterruptedException ie) {
                            Thread.currentThread().interrupt();
                        }
                    }

                    WebElement panel = driver.findElement(By.id(panelId));
                    String panelClass = panel.getAttribute("class");
                    System.out.println("DEBUG: ensureSubPanelsExpanded - panel " + panelId
                            + " class: " + panelClass + " (attempt " + attempt + ")");

                    if (panelClass != null && panelClass.contains("collapsed")) {
                        System.out.println("DEBUG: Expanding sub-panel: " + panelId);
                        try {
                            panel.click();
                        } catch (Exception clickEx) {
                            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", panel);
                        }
                        try {
                            Thread.sleep(300);
                        } catch (InterruptedException ie) {
                            Thread.currentThread().interrupt();
                        }
                    } else {
                        System.out.println("DEBUG: Sub-panel already expanded: " + panelId);
                    }
                    break; // Success, move to next panel
                } catch (org.openqa.selenium.NoSuchElementException e) {
                    System.out.println("DEBUG: Sub-panel not found: " + panelId
                            + " (attempt " + attempt + " of " + maxAttempts + ")");
                    if (attempt == maxAttempts) {
                        System.out.println("DEBUG: Sub-panel " + panelId
                                + " may not exist on this page variant - skipping");
                    }
                } catch (Exception e) {
                    System.out.println("DEBUG: Error expanding sub-panel " + panelId
                            + " (attempt " + attempt + "): " + e.getMessage());
                    if (attempt == maxAttempts) {
                        System.out.println("DEBUG: Failed to expand sub-panel " + panelId + " after retries");
                    }
                }
            }
        }

        // Also try SNB Attributes panel which uses a different ID pattern
        try {
            List<WebElement> snbPanels = driver.findElements(By.xpath("//a[contains(@id,'SNB_Attributes_Static')]"));
            for (WebElement snbPanel : snbPanels) {
                String cls = snbPanel.getAttribute("class");
                if (cls != null && cls.contains("collapsed")) {
                    System.out.println("DEBUG: Expanding SNB Attributes panel");
                    try {
                        snbPanel.click();
                    } catch (Exception clickEx) {
                        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", snbPanel);
                    }
                    try {
                        Thread.sleep(200);
                    } catch (InterruptedException ie) {
                        Thread.currentThread().interrupt();
                    }
                }
            }
        } catch (Exception e) {
            System.out.println("DEBUG: SNB Attributes panel handling: " + e.getMessage());
        }
    }

    /**
     * Clicks the "Reset to Default View" button on the results table.
     * This discards column selection, sort, column ordering and sizing
     * that may have been changed by previous tests.
     *
     * <p>HTML element:
     * &lt;a class="DTTT_button ui-button templateButton resetSettingsButton"
     *    id="ToolTables_SNB_WLM_MyAlertsSearchResults_interactiveListTable_4"
     *    title="Discard column selection, sort and column ordering and sizing"&gt;
     *    &lt;span&gt;Reset to Default View&lt;/span&gt;
     * &lt;/a&gt;
     * &lt;a class="resetButton ilInputButton iconbutton ab-icon ab-icon-reset"
     *    title="Reset to default view settings"&gt;&lt;/a&gt;
     */
    private void clickResetToDefaultView() {
        System.out.println("DEBUG: clickResetToDefaultView - attempting to reset results table view");
        try {
            // Primary: try the resetSettingsButton (@FindBy element)
            // Use short timeout (2s) - if button isn't visible quickly, it doesn't exist yet (no results)
            if (utils.isElementPresent(resetToDefaultViewButton)) {
                try {
                    // Try direct click first (fast path)
                    resetToDefaultViewButton.click();
                    System.out.println("DEBUG: clickResetToDefaultView - resetSettingsButton clicked successfully");
                    waits.waitForProcessingToFinish(processingTable);
                    return;
                } catch (Exception e) {
                    System.out.println("DEBUG: clickResetToDefaultView - direct click failed, trying JS: " + e.getMessage());
                    try {
                        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", resetToDefaultViewButton);
                        waits.waitForProcessingToFinish(processingTable);
                        System.out.println("DEBUG: clickResetToDefaultView - resetSettingsButton JS click succeeded");
                        return;
                    } catch (Exception jsEx) {
                        System.out.println("DEBUG: clickResetToDefaultView - resetSettingsButton JS click also failed: " + jsEx.getMessage());
                    }
                }
            } else {
                System.out.println("DEBUG: clickResetToDefaultView - resetSettingsButton not present (results table likely doesn't exist yet)");
            }

            // Fallback: try finding the ab-icon-reset button
            List<WebElement> resetIcons = driver.findElements(By.xpath(
                    "//a[contains(@class,'ab-icon-reset') and contains(@title,'Reset')]"
            ));
            if (!resetIcons.isEmpty()) {
                WebElement resetIcon = resetIcons.get(0);
                try {
                    resetIcon.click();
                    waits.waitForProcessingToFinish(processingTable);
                    System.out.println("DEBUG: clickResetToDefaultView - ab-icon-reset clicked successfully");
                    return;
                } catch (Exception e) {
                    ((JavascriptExecutor) driver).executeScript("arguments[0].click();", resetIcon);
                    waits.waitForProcessingToFinish(processingTable);
                    System.out.println("DEBUG: clickResetToDefaultView - ab-icon-reset JS click succeeded");
                    return;
                }
            }

            System.out.println("DEBUG: clickResetToDefaultView - no reset button found (results table may not be visible yet, this is OK)");
        } catch (Exception e) {
            System.out.println("DEBUG: clickResetToDefaultView - skipped: " + e.getMessage());
        }
    }

    /**
     * Clicks the "Clear" button on the search form to remove all search criteria.
     *
     * <p>HTML element:
     * &lt;a type="button" role="button" class="textbutton left" id="clear"
     *    data-cspid="clear_SNB_WLM_MyAlertsSearch_left_bottom"&gt;
     *    &lt;span id="clear_spanicon"&gt;Clear&lt;/span&gt;
     * &lt;/a&gt;
     *
     * <p>If the Clear button is not clickable, falls back to JavaScript form reset.
     */
    private void clickClearSearchForm() {
        System.out.println("DEBUG: clickClearSearchForm - attempting to clear search form");
        try {
            // Primary: click the Clear button anchor (<a id="clear">)
            if (utils.isElementPresent(clearButtonAnchor)) {
                try {
                    clearButtonAnchor.click();
                    System.out.println("DEBUG: clickClearSearchForm - Clear anchor clicked successfully");
                    try {
                        Thread.sleep(300);
                    } catch (InterruptedException ie) {
                        Thread.currentThread().interrupt();
                    }
                    return;
                } catch (Exception e) {
                    System.out.println("DEBUG: clickClearSearchForm - Clear anchor click failed, trying JS: " + e.getMessage());
                    // Try JS click on the anchor
                    try {
                        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", clearButtonAnchor);
                        System.out.println("DEBUG: clickClearSearchForm - Clear anchor JS click succeeded");
                        try {
                            Thread.sleep(300);
                        } catch (InterruptedException ie) {
                            Thread.currentThread().interrupt();
                        }
                        return;
                    } catch (Exception jsEx) {
                        System.out.println("DEBUG: clickClearSearchForm - Clear anchor JS click also failed: " + jsEx.getMessage());
                    }
                }
            }

            // Secondary: try the span inside the clear button
            if (utils.isElementPresent(clearButton)) {
                try {
                    clearButton.click();
                    System.out.println("DEBUG: clickClearSearchForm - Clear span clicked successfully");
                    try {
                        Thread.sleep(300);
                    } catch (InterruptedException ie) {
                        Thread.currentThread().interrupt();
                    }
                    return;
                } catch (Exception e) {
                    System.out.println("DEBUG: clickClearSearchForm - Clear span click failed: " + e.getMessage());
                }
            }

            // Tertiary: try finding the clear button by data-cspid
            try {
                WebElement clearByCspId = driver.findElement(By.xpath(
                        "//a[@data-cspid='clear_SNB_WLM_MyAlertsSearch_left_bottom']"
                ));
                clearByCspId.click();
                System.out.println("DEBUG: clickClearSearchForm - Clear by data-cspid clicked successfully");
                try {
                    Thread.sleep(300);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
                return;
            } catch (Exception e) {
                System.out.println("DEBUG: clickClearSearchForm - Clear by data-cspid failed: " + e.getMessage());
            }

            // Last resort fallback: manually clear text fields using JS
            System.out.println("DEBUG: clickClearSearchForm - all Clear button attempts failed, falling back to JS form reset");
            ((JavascriptExecutor) driver).executeScript(
                    "var form = document.querySelector('form[name=\"SNB_WLM_MyAlertsSearchForm\"]');"
                    + "if (form) {"
                    + "  var inputs = form.querySelectorAll('input[type=\"text\"], input.ab-value');"
                    + "  for (var i = 0; i < inputs.length; i++) {"
                    + "    if (inputs[i].type !== 'hidden') { inputs[i].value = ''; }"
                    + "  }"
                    + "  var selects = form.querySelectorAll('select');"
                    + "  for (var i = 0; i < selects.length; i++) {"
                    + "    if (!selects[i].multiple) { selects[i].selectedIndex = 0; }"
                    + "  }"
                    + "}"
            );
        } catch (Exception e) {
            System.out.println("DEBUG: clickClearSearchForm - error: " + e.getMessage());
        }
    }

    /**
     * Safely resets the result view. If the dropdown/button is not accessible
     * (e.g. section is collapsed or element is stale), it catches the error gracefully.
     */
    public void safeResetResultView() {
        try {
            waits.waitForProcessingToFinish(processingTable);
            waits.waitForElementToBeClickableAndClick(changeOrResetViewDropdown);
            waits.waitForElementToBeClickableAndClick(resetResultViewButton);
            System.out.println("DEBUG: safeResetResultView - completed successfully");
        } catch (Exception e) {
            System.out.println("DEBUG: safeResetResultView - could not reset (this is OK if results section is not yet visible): " + e.getMessage());
        }
    }

    public void clickSearch() {
        long startTime = System.nanoTime();

        if (utils.isElementPresent(searchButton)) {
            long clickStart = System.nanoTime();
            try {
                searchButton.click();
            } catch (Exception e) {
                // Fallback to JavaScript click if regular click fails
                System.out.println("PERF: clickSearch - regular click failed, using JavaScript click");
                ((JavascriptExecutor) driver).executeScript("arguments[0].click();", searchButton);
            }
            long clickEnd = System.nanoTime();
            System.out.println("PERF: clickSearch - actual click took " + ((clickEnd - clickStart) / 1_000_000) + " ms");

            long waitStart = System.nanoTime();
            waits.waitForProcessingToFinish(processingTable);
            long waitEnd = System.nanoTime();
            System.out.println("PERF: clickSearch - waitForProcessingToFinish took " + ((waitEnd - waitStart) / 1_000_000) + " ms");
        }

        long endTime = System.nanoTime();
        System.out.println("PERF: clickSearch - TOTAL took " + ((endTime - startTime) / 1_000_000) + " ms");
    }

    public void selectColumnToBeVisible(String column) {
        waits.waitForElementToBeClickable(plusMinusColumns);
        clickColumnIfNotSelectedOnPlusMinusDropdown(column);
        clickColumnOnPlusMinusDropdown(column);
        String labelPath = "//div[text()=\"" + column + "\"]";
        WebElement columnLabel = driver.findElement(By.xpath(labelPath));
        waits.waitForElementVisibility(columnLabel);
        if (utils.isElementPresent(processingField)) {
            waits.waitForElementInvisibility(processingField, 10);
        }
    }

    public void resetResultView() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(changeOrResetViewDropdown);
        waits.waitForElementToBeClickableAndClick(resetResultViewButton);
    }

    public void selectColumnToBeInvisible(String column) {
        String checkboxPath = "//span[text()=\"" + column + "\"]/preceding-sibling::input";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            waits.waitForElementToBeClickable(columnCheckbox);
            if (columnCheckbox.isSelected()) {
                columnCheckbox.click();
            }
        } catch (Exception e) {
            System.out.println("Could not find the checkbox for the column");
        }
        clickColumnOnPlusMinusDropdown(column);
    }

    public void clickColumnIfNotSelectedOnPlusMinusDropdown(String column) {
        waits.waitForElementToBeClickableAndClick(plusMinusColumns);
        try {
            Thread.sleep(2000);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }

    public void clickColumnOnPlusMinusDropdown(String column) {
        String checkboxPath = "//span[text()='" + column + "']/preceding-sibling::input";
        WebElement columnCheckbox = driver.findElement(By.xpath(checkboxPath));
        JavascriptExecutor executor = (JavascriptExecutor)driver;
        executor.executeScript("arguments[0].click();", columnCheckbox);
    }

    public boolean isColumnVisible(String column) {
        String columnPath = "//div[text()=\"" + column + "\"]";
        return utils.isElementPresent(By.xpath(columnPath));
    }

    public boolean isOrgUnitOptionPresent(String option) {
        try {
            if (!organizationUnitDropDown.isDisplayed()) {
                minMaxButton.click();
            }
            waits.waitForElementToBeClickable(organizationUnitDropDown);
            new Select(organizationUnitDropDown).selectByVisibleText(option);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public void fillDateFromField(String date) {
        if (utils.isElementPresent(createdBetweenFrom)) {
            waits.waitForElementToBeClickableAndClick(minMaxButton);
        }
        waits.waitForElementToBeClickable(createdBetweenFrom);
        createdBetweenFrom.clear();
        createdBetweenFrom.sendKeys(date);
    }

    public void fillSearchAlertIdField(String id) {
        searchAlertId.sendKeys(id);
    }

    public void selectFirstAvailableCustomerLinkOfAlert() {
        waits.waitForElementToBeClickableAndClick(firstMainCustomerName);
    }

    public void expandSearchMyAlertsSection() {
        if (!searchAlertId.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(searchMyAlertsExpandArrow);
        }
    }

    public void iMaximiseSearchMyAlertsSection() throws Throwable {
        String xpath = "//*[@id=\"outerSectionSNB_WLM_MyAlertsSearch\"]/div[1]/span";
        waits.waitForElementVisibility(By.xpath(xpath));
        driver.findElement(By.xpath(xpath)).click();

        String[] panelIds = {
                "WLM_AlertsSearch_LinkedTo_Static",
                "WLM_AlertsSearch_SupplementaryAttr_Static"
        };
        for (String panelId : panelIds) {
            By expandButton = By.id(panelId);
            waits.waitForElementVisibility(expandButton);
            WebElement button = driver.findElement(expandButton);
            if (button.getAttribute("class").contains("collapsed")) {
                button.click();
            }
        }
    }

    public void searchRememberedAlert() {
        resetResultView();
        expandSearchMyAlertsSection();
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementVisibility(searchAlertId);
        searchAlertId.clear();
        searchAlertId.sendKeys(scenarioDataContainer.getValue("alertId"));
    }

    public void linkAlertToFirstCaseInRelatedCasesPopup() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(firstLinkCaseButtonInRelatedCasesPopup);
    }

    public void clickOnRelatedCasesForFirstAlert() {
        waits.waitForProcessingToFinish(processingTable);
        waits.waitForElementToBeClickableAndClick(firstRelatedCase);
    }

    public String getFirstCaseNameFromRelatedCasesPopup() {
        waits.waitForProcessingToFinish(processingTable);
        return firstCaseNameInRelatedCasesPopup.getText();
    }

    public boolean isCaseNameVisibleInFirstAlertRow(String caseName) {
        String firstCaseName = firstCaseNameInAlertRow.getText();
        return firstCaseName.contains(caseName);
    }

    private void waitForProcessingToFinish() {
        waits.waitForElementVisibility(processingField);
        waits.waitForElementInvisibility(processingField);
    }

    public List<WebElement> getListOfAlertsSearchResults() {
        String listXpath = SimpleSupport
                .getXpathForListOfElementInElement(alertsSearchResultsTable.getAttribute("id"));
        waits.waitForElementInvisibility(processingField);
        waits.waitForElementVisibility(By.xpath(listXpath));
        return driver.findElements(By.xpath(listXpath));
    }

    public void selectStatus(String status) {
        String path = "//select[@id=\"EIM_MyAlertsSearch_6__STATUS_ID\"]/option[contains(text(),\"" + status + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void selectType(String type) {
        String path = "//select[@id=\"EIM_MyAlertsSearch_6__DOMAIN_ID\"]/option[contains(text(),\"" + type + "\")]";
        waits.waitForElementToBeClickableAndClick(By.xpath(path));
    }

    public void selectFirstAvailableAlert() {
        waits.waitForElementInvisibility(processingField);
        waits.waitForElementToBeClickable(firstAvailableAlert);
        try {
            firstAvailableAlert.click();
        } catch (org.openqa.selenium.ElementClickInterceptedException e) {
            ((JavascriptExecutor) driver).executeScript("arguments[0].click();", firstAvailableAlert);
        }
    }

    public void maximiseSearchWindow() {
        waits.waitForElementToBeClickableAndClick(minMaxButton);
    }

    public void maximiseLinkedToSection() {
        if (!caseNameFieldInLinkedToSection.isDisplayed()) {
            waits.waitForElementToBeClickableAndClick(linkedToLabel);
        }
    }

    public boolean isSearchForMyAlertsMaximized() {
        waits.waitForElementToBeClickable(linkedToLabel);
        return (searchAlertId.isDisplayed()
                && clearButton.isDisplayed()
                && searchButton.isDisplayed()
                && createdBetweenFrom.isDisplayed());
    }

    public void fillMyAlertsFields(Map<String, String> criteria) {
        Map<String, WebElement> fieldToElement = new HashMap<>();
        fieldToElement.put("Alert ID", searchAlertId);
        fieldToElement.put("Message ID", messageId);
        fieldToElement.put("Unique Message Reference", uniqueMessageReferenceInput);
        fieldToElement.put("Transaction Reference 20", transactionReference20);
        fieldToElement.put("Transaction Reference 21", transactionReference21);
        fieldToElement.put("Date From", createdBetweenFrom);
        fieldToElement.put("Date To", dateTo);
        fieldToElement.put("Message Direction", txnDirectionDropDown);
        fieldToElement.put("Assigned To", assignedToField);
        fieldToElement.put("Assigned By", assignedByField);
        fieldToElement.put("Active/Inactive", activeFlag);
        fieldToElement.put("Status", alertStatus);
        fieldToElement.put("Type/Sub-Type", typeSubTypeDropDown);
        fieldToElement.put("Data Source", dataSourceDropDown);
        fieldToElement.put("Detection Check", detectionCheckDropDown);
        fieldToElement.put("Amount Between", amountBetween);
        fieldToElement.put("Currency", currencyValue);
        fieldToElement.put("Requester Account Number - IBAN", requesterAccountNumberIban);
        fieldToElement.put("Receiver Account Number - IBAN", receiverAccountNumberIban);
        fieldToElement.put("Requester Name", requesterName);
        fieldToElement.put("Receiver Name", receiverName);
        fieldToElement.put("Receiver BIC", receiverBic);
        fieldToElement.put("Sender BIC", senderBic);
        fieldToElement.put("Third Party BIC", thirdpartyBic);
        fieldToElement.put("Information Requested?", informationRequested);
        fieldToElement.put("Follow-up", followUp);
        fieldToElement.put("Value Date", valueDate);
        fieldToElement.put("Priority?", priorityField);

        // Wait for all relevant elements to be visible
        for (Map.Entry<String, String> entry : criteria.entrySet()) {
            String field = entry.getKey();
            if (fieldToElement.containsKey(field) && fieldToElement.get(field) != null) {
                waits.waitForElementVisibility(fieldToElement.get(field));
            }
        }

        for (Map.Entry<String, String> entry : criteria.entrySet()) {
            String field = entry.getKey();
            String value = entry.getValue();
            if ("field".equalsIgnoreCase(field) || "value".equalsIgnoreCase(field)) {
                continue;
            }
            System.out.println("Processing field: " + field + ", value: " + value);
            if (value != null) {
                switch (field) {
                    case "Alert ID":
                    case "ALert ID":
                        value = value.equals("remembered") ? scenarioDataContainer.getValue("alertId") : value;
                        searchAlertId.clear();
                        searchAlertId.sendKeys(value);
                        break;
                    case "Message ID":
                        messageId.clear();
                        messageId.sendKeys(value);
                        break;
                    case "Unique Message Reference":
                        uniqueMessageReferenceInput.clear();
                        uniqueMessageReferenceInput.sendKeys(value);
                        break;
                    case "Transaction Reference 20":
                        transactionReference20.clear();
                        transactionReference20.sendKeys(value);
                        break;
                    case "Transaction Reference 21":
                        transactionReference21.clear();
                        transactionReference21.sendKeys(value);
                        break;
                    case "Date From":
                        if ("<today>".equalsIgnoreCase(value)) {
                            value = java.time.LocalDate.now()
                                    .format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy"));
                        }
                        createdBetweenFrom.clear();
                        createdBetweenFrom.sendKeys(value);
                        break;
                    case "Date To":
                        if ("<today>".equalsIgnoreCase(value)) {
                            value = java.time.LocalDate.now()
                                    .format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy"));
                        }
                        dateTo.clear();
                        dateTo.sendKeys(value);
                        break;
                    case "Message Direction":
                        utils.chooseValueFromSelectDropdown(txnDirectionDropDown, value);
                        break;
                    case "Assigned To":
                        assignedToField.clear();
                        assignedToField.sendKeys(value);
                        break;
                    case "Assigned By":
                        assignedByField.clear();
                        assignedByField.sendKeys(value);
                        break;
                    case "Active/Inactive":
                        utils.chooseValueFromSelectDropdown(activeFlag, value);
                        break;
                    case "Status":
                        expandSearchMyAlertsSection();
                        WebElement input = alertStatus.findElement(By.cssSelector(".chosen-choices input.chosen-search-input"));
                        input.clear();
                        input.click();
                        input.sendKeys(value + Keys.ENTER);
                        break;
                    case "Type/Sub-Type":
                        utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, value);
                        break;
                    case "Data Source":
                        utils.chooseValueFromSelectDropdown(dataSourceDropDown, value);
                        break;
                    case "Detection Check":
                        utils.chooseValueFromSelectDropdown(detectionCheckDropDown, value);
                        break;
                    case "Amount Between":
                        amountBetween.clear();
                        amountBetween.sendKeys(value);
                        break;
                    case "Currency":
                        utils.chooseValueFromSelectDropdown(currencyValue, value);
                        break;
                    case "Requester Account Number - IBAN":
                    case "Requester Account - IBAN":
                        requesterAccountNumberIban.clear();
                        requesterAccountNumberIban.sendKeys(value);
                        break;
                    case "Receiver Account Number - IBAN":
                    case "Receiver Account - IBAN":
                        receiverAccountNumberIban.clear();
                        receiverAccountNumberIban.sendKeys(value);
                        break;
                    case "Requester Name":
                        requesterName.clear();
                        requesterName.sendKeys(value);
                        break;
                    case "Receiver Name":
                        receiverName.clear();
                        receiverName.sendKeys(value);
                        break;
                    case "Receiver BIC":
                        receiverBic.clear();
                        receiverBic.sendKeys(value);
                        break;
                    case "Sender BIC":
                        senderBic.clear();
                        senderBic.sendKeys(value);
                        break;
                    case "Third Party BIC":
                        thirdpartyBic.clear();
                        thirdpartyBic.sendKeys(value);
                        break;
                    case "Information Requested?":
                        Select infoRequestedSelect = new Select(informationRequested);
                        if ("Yes".equalsIgnoreCase(value)) {
                            infoRequestedSelect.selectByValue("Y");
                        } else if ("No".equalsIgnoreCase(value)) {
                            infoRequestedSelect.selectByValue("N");
                        } else {
                            infoRequestedSelect.selectByValue("");
                        }
                        break;
                    case "Follow-up":
                        utils.chooseValueFromSelectDropdown(followUp, value);
                        break;
                    case "Value Date":
                        valueDate.clear();
                        valueDate.sendKeys(value);
                        break;
                    case "Priority?":
                        utils.chooseValueFromSelectDropdown(priorityField, value);
                        break;
                    default:
                        System.out.println("Unsupported field encountered: " + field);
                        throw new IllegalArgumentException("Unsupported field: " + field);
                }
            }
        }
    }

    /**
     * Function which allows to use dynamic filter on the result section of search screen
     */
    public void dynamicallyFilterBasedOnTheColumn(MyAlerts myAlerts, List<Map<String, String>> mapList) {
        for (Map<String, String> aList : mapList) {
            String field = aList.get("field");
            String value = aList.get("value");
            if (value != null) {
                switch (field) {
                    case "Customer Risk Rate":
                        waits.waitForElementVisibility(customerRiskRateFilterCell);
                        customerRiskRateFilterCell.clear();
                        customerRiskRateFilterCell.sendKeys(myAlerts.getCustomerRiskRate());
                        break;
                    case "Branch":
                        waits.waitForElementVisibility(branchFilterCell);
                        branchFilterCell.clear();
                        branchFilterCell.sendKeys(myAlerts.getBranch());
                        break;
                    case "Relationship Manager":
                        waits.waitForElementVisibility(relationshipManagerFilterCell);
                        relationshipManagerFilterCell.clear();
                        relationshipManagerFilterCell.sendKeys(myAlerts.getRelationshipManager());
                        break;
                    case "Case Status":
                        waits.waitForElementVisibility(caseStatusFilterCell);
                        caseStatusFilterCell.clear();
                        caseStatusFilterCell.sendKeys(myAlerts.getCaseStatus());
                        waits.waitForElementToBeClickableAndClick(caseStatusFilterArrowToDropdown);
                        break;
                    case "Case Reason":
                        waits.waitForElementVisibility(caseReasonFilterCell);
                        caseReasonFilterCell.clear();
                        caseReasonFilterCell.sendKeys(myAlerts.getCaseReason());
                        break;
                    case "PEP":
                        waits.waitForElementVisibility(pepFilterCell);
                        pepFilterCell.clear();
                        pepFilterCell.sendKeys(myAlerts.getPep());
                        break;
                    case "RCA":
                        waits.waitForElementVisibility(rcaFilterCell);
                        rcaFilterCell.clear();
                        rcaFilterCell.sendKeys(myAlerts.getRca());
                        break;
                    default:
                        break;
                }
            }
        }
    }

    /**
     * Filter results by column name and value on MyAlerts search results table
     * This method handles the specific structure of MyAlerts filter row
     */
    public void filterResultsByColumnAndValue(String columnName, String filterValue) {
        waits.waitForProcessingToFinish(processingTable);

        try {
            // Wait a bit for the table to be fully rendered
            Thread.sleep(500);
        } catch (InterruptedException e) {
            e.printStackTrace();
        }

        int retries = 3;
        while (retries-- > 0) {
            try {
                WebElement filterElement = null;

                // First, try to find a regular input with the title attribute
                List<WebElement> inputs = driver.findElements(By.xpath(
                        "//input[@title='" + columnName + "' and contains(@id, 'SNB_WLM_MyAlertsSearchResults_interactiveListTable')]"
                ));

                for (WebElement input : inputs) {
                    if (input.isDisplayed() && !input.getAttribute("id").isEmpty()) {
                        filterElement = input;
                        break;
                    }
                }

                // If not found, try to find combobox input
                if (filterElement == null) {
                    List<WebElement> comboInputs = driver.findElements(By.xpath(
                            "//span[contains(@class,'ui-combobox')]//input[@title='" + columnName + "' and @autocomplete='off']"
                    ));

                    for (WebElement comboInput : comboInputs) {
                        if (comboInput.isDisplayed()) {
                            filterElement = comboInput;
                            break;
                        }
                    }
                }

                // If still not found, try to find select element
                if (filterElement == null) {
                    List<WebElement> selects = driver.findElements(By.xpath(
                            "//select[@title='" + columnName + "' and contains(@id, 'SNB_WLM_MyAlertsSearchResults_interactiveListTable')]"
                    ));

                    for (WebElement select : selects) {
                        try {
                            new org.openqa.selenium.support.ui.Select(select).selectByVisibleText(filterValue);
                            waits.waitForProcessingToFinish(processingTable);
                            return;
                        } catch (Exception e) {
                            // Try next select or throw error if last retry
                        }
                    }
                }

                if (filterElement != null) {
                    // Scroll the element into view
                    ((JavascriptExecutor) driver).executeScript("arguments[0].scrollIntoView({block: 'center'});", filterElement);

                    try {
                        Thread.sleep(300);
                    } catch (InterruptedException e) {
                        e.printStackTrace();
                    }

                    // Click and clear the field
                    waits.waitForElementToBeClickable(filterElement);
                    filterElement.click();
                    filterElement.clear();

                    // Send the filter value
                    String trimmedValue = filterValue == null ? "" : filterValue.trim();
                    filterElement.sendKeys(trimmedValue);

                    // Trigger the filter
                    filterElement.sendKeys(Keys.ENTER);

                    // Wait for processing to finish
                    waits.waitForProcessingToFinish(processingTable);
                    return;
                } else {
                    throw new org.openqa.selenium.NoSuchElementException("No filter input/select found for column: " + columnName);
                }

            } catch (org.openqa.selenium.StaleElementReferenceException e) {
                if (retries == 0) {
                    throw new RuntimeException("Failed to filter by column '" + columnName + "' after retries due to stale element", e);
                }
                // Retry
                try {
                    Thread.sleep(500);
                } catch (InterruptedException ie) {
                    ie.printStackTrace();
                }
            }
        }
    }

    /**
     * Optimized version of fillMyAlertsFields using functional programming approach
     * This method reduces complexity and improves performance
     */
    public void fillMyAlertsFieldsFaster(MyAlerts myAlerts, Map<String, String> criteria) {
        System.out.println("DEBUG: Starting to fill My Alerts search criteria (optimized)");

        // NOTE: Panel expansion is now handled by ensureSearchPanelReady() before this method is called.
        // We removed expandPanelsUsingHelper() because it had buggy logic that could collapse panels.

        Map<String, Consumer<String>> fieldActions = new HashMap<>();
        fieldActions.put("Alert ID", v -> setTextField(searchAlertId, v));
        fieldActions.put("ALert ID", v -> setTextField(searchAlertId, v));
        fieldActions.put("Message ID", v -> setTextField(messageId, v));
        fieldActions.put("Unique Message Reference", v -> setTextField(uniqueMessageReferenceInput, v));
        fieldActions.put("Transaction Reference 20", v -> setTextField(transactionReference20, v));
        fieldActions.put("Transaction Reference 21", v -> setTextField(transactionReference21, v));
        fieldActions.put("Date From", v -> setTextField(createdBetweenFrom, resolveToday(v)));
        fieldActions.put("Date To", v -> setTextField(dateTo, resolveToday(v)));
        fieldActions.put("Message Direction", v -> utils.chooseValueFromSelectDropdown(txnDirectionDropDown, v));
        fieldActions.put("Assigned To", v -> setTextField(assignedToField, v));
        fieldActions.put("Assigned By", v -> setTextField(assignedByField, v));
        fieldActions.put("Active/Inactive", v -> utils.chooseValueFromSelectDropdown(activeFlag, v));
        fieldActions.put("Status", this::fillStatusField);
        fieldActions.put("Type/Sub-Type", v -> utils.chooseValueFromSelectDropdown(typeSubTypeDropDown, v));
        fieldActions.put("Data Source", v -> utils.chooseValueFromSelectDropdown(dataSourceDropDown, v));
        fieldActions.put("Detection Check", v -> utils.chooseValueFromSelectDropdown(detectionCheckDropDown, v));
        fieldActions.put("Amount Between", v -> setTextField(amountBetween, v));
        fieldActions.put("Currency", v -> utils.chooseValueFromSelectDropdown(currencyValue, v));
        fieldActions.put("Requester Account Number - IBAN", v -> setTextField(requesterAccountNumberIban, v));
        fieldActions.put("Requester Account - IBAN", v -> setTextField(requesterAccountNumberIban, v));
        fieldActions.put("Receiver Account Number - IBAN", v -> setTextField(receiverAccountNumberIban, v));
        fieldActions.put("Receiver Account - IBAN", v -> setTextField(receiverAccountNumberIban, v));
        fieldActions.put("Requester Name", v -> setTextField(requesterName, v));
        fieldActions.put("Receiver Name", v -> setTextField(receiverName, v));
        fieldActions.put("Receiver BIC", v -> setTextField(receiverBic, v));
        fieldActions.put("Sender BIC", v -> setTextField(senderBic, v));
        fieldActions.put("Third Party BIC", v -> setTextField(thirdpartyBic, v));
        fieldActions.put("Information Requested?", this::fillInformationRequestedField);
        fieldActions.put("Follow-up", v -> utils.chooseValueFromSelectDropdown(followUp, v));
        fieldActions.put("Value Date", v -> setTextField(valueDate, v));
        fieldActions.put("Priority?", v -> utils.chooseValueFromSelectDropdown(priorityField, v));

        for (Map.Entry<String, String> entry : criteria.entrySet()) {
            String field = entry.getKey();
            String value = entry.getValue();

            if ("field".equalsIgnoreCase(field) || "value".equalsIgnoreCase(field)) {
                continue;
            }

            if (value == null) {
                System.out.println("DEBUG: Skipping null value for field: " + field);
                continue;
            }

            if ("remembered".equalsIgnoreCase(value)) {
                value = resolveRememberedValue(field);
                System.out.println("DEBUG: Resolved remembered value for " + field + ": " + value);
                if (value == null) {
                    System.out.println("DEBUG: No remembered value found for field: " + field);
                    continue;
                }
            }

            Consumer<String> action = fieldActions.get(field);
            if (action != null) {
                try {
                    long fieldStart = System.nanoTime();
                    action.accept(value);
                    long fieldEnd = System.nanoTime();
                    System.out.println("PERF: field '" + field + "' took " + ((fieldEnd - fieldStart) / 1_000_000) + " ms");
                    System.out.println("DEBUG: Successfully set value for field: " + field);
                } catch (Exception e) {
                    System.out.println("DEBUG: Error setting field " + field + ": " + e.getMessage());
                    throw e;
                }
            } else {
                System.out.println("DEBUG: Unsupported field encountered: " + field);
                throw new IllegalArgumentException("Unsupported field: " + field);
            }
        }
        System.out.println("DEBUG: Completed filling My Alerts search criteria");
    }

    /**
     * DEPRECATED: This method is obsolete and should NOT be used.
     * It has buggy logic that can collapse panels instead of expanding them.
     * Use ensureSearchPanelReady() instead, which properly handles panel state.
     *
     * @deprecated Replaced by ensureSearchPanelReady() which is called before fillMyAlertsFieldsFaster()
     */
    @Deprecated
    private void expandPanelsUsingHelper() {
        System.out.println("DEBUG: Starting expandPanelsUsingHelper for My Alerts (OPTIMIZED version)");
        long startTime = System.currentTimeMillis();

        // Based on working method from GenericStepDefs.iMaximiseSearchMyAlertsSection()
        // Expand main section first
        try {
            String mainSectionXpath = "//*[@id=\"outerSectionSNB_WLM_MyAlertsSearch\"]/div[1]/span";
            waits.waitForElementVisibility(By.xpath(mainSectionXpath), 2);
            WebElement mainSection = driver.findElement(By.xpath(mainSectionXpath));
            if (mainSection.getAttribute("class") != null && mainSection.getAttribute("class").contains("ab-collapse")) {
                System.out.println("DEBUG: Expanding main Search My Alerts section");
                mainSection.click();
                // Short wait for animation - panel expansion doesn't trigger processing indicator
                try {
                    Thread.sleep(300);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                }
            }
        } catch (Exception e) {
            System.out.println("DEBUG: Main section already expanded or not found: " + e.getMessage());
        }

        // Expand sub-panels using the PROVEN approach with CSS class checking
        String[] panelIds = {
                "WLM_AlertsSearch_LinkedTo_Static",
                "WLM_AlertsSearch_SupplementaryAttr_Static"
        };

        for (String panelId : panelIds) {
            By panelBy = By.id(panelId);
            int attempts = 0;
            while (attempts < 3) {
                try {
                    System.out.println("DEBUG: Attempting to expand panel: " + panelId + " (attempt " + (attempts + 1) + ")");
                    waits.waitForElementVisibility(panelBy, 2);
                    WebElement panel = driver.findElement(panelBy);
                    String panelClass = panel.getAttribute("class");
                    System.out.println("DEBUG: Panel " + panelId + " class: " + panelClass);

                    if (panelClass != null && panelClass.contains("collapsed")) {
                        System.out.println("DEBUG: Panel " + panelId + " is collapsed, clicking to expand...");
                        panel.click();
                        // Short wait for CSS animation - panel expansion is instant, no processing needed
                        try {
                            Thread.sleep(200);
                        } catch (InterruptedException ie) {
                            Thread.currentThread().interrupt();
                        }
                        System.out.println("DEBUG: Panel " + panelId + " expanded successfully");
                    } else {
                        System.out.println("DEBUG: Panel " + panelId + " already expanded");
                    }
                    break; // success
                } catch (org.openqa.selenium.TimeoutException e) {
                    attempts++;
                    System.out.println("DEBUG: Panel " + panelId + " not found, attempt " + attempts + " of 3");
                    if (attempts < 3) {
                        try {
                            Thread.sleep(300);
                        } catch (InterruptedException ie) {
                            Thread.currentThread().interrupt();
                        }
                    }
                } catch (Exception e) {
                    System.out.println("DEBUG: Error expanding panel " + panelId + ": " + e.getMessage());
                    break;
                }
            }
        }

        long endTime = System.currentTimeMillis();
        System.out.println("DEBUG: expandPanelsUsingHelper completed (OPTIMIZED) in " + (endTime - startTime) + " ms");
    }

    private void setTextField(WebElement element, String value) {
        waits.waitForElementVisibility(element);
        element.clear();
        element.sendKeys(value);
    }

    private String resolveToday(String value) {
        if ("<today>".equalsIgnoreCase(value)) {
            return java.time.LocalDate.now().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy"));
        }
        return value;
    }

    private String resolveRememberedValue(String field) {
        if (field == null) {
            return null;
        }

        switch (field) {
            case "Alert ID":
            case "ALert ID":
                return scenarioDataContainer.getValue("alertId");

            case "Message ID": {
                String currentTxnId = scenarioDataContainer.getValue("currentTransactionId");
                if (currentTxnId != null && !currentTxnId.isEmpty()) {
                    System.out.println("DEBUG: Using current transaction ID: " + currentTxnId);
                    return currentTxnId;
                }

                String txnIds = scenarioDataContainer.getValue("transactionIds");
                if (txnIds != null && !txnIds.isEmpty()) {
                    String[] ids = txnIds.replaceAll("[\\[\\]]", "").split(",");
                    if (ids.length > 0) {
                        String latestTxnId = ids[ids.length - 1].trim();
                        System.out.println("DEBUG: Using latest transaction ID from list: " + latestTxnId);
                        return latestTxnId;
                    }
                }

                System.out.println("DEBUG: No transaction ID found");
                return null;
            }

            default:
                return null;
        }
    }

    private void fillStatusField(String value) {
        expandSearchMyAlertsSection();
        WebElement input = alertStatus.findElement(By.cssSelector(".chosen-choices input.chosen-search-input"));
        input.clear();
        input.click();
        input.sendKeys(value + Keys.ENTER);
    }

    private void fillInformationRequestedField(String value) {
        Select infoRequestedSelect = new Select(informationRequested);
        if ("Yes".equalsIgnoreCase(value)) {
            infoRequestedSelect.selectByValue("Y");
        } else if ("No".equalsIgnoreCase(value)) {
            infoRequestedSelect.selectByValue("N");
        } else {
            infoRequestedSelect.selectByValue("");
        }
    }
}

