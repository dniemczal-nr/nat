package com.netreveal.support.pages;

import com.netreveal.pages.*;
import com.netreveal.support.helperRecords.*;
import org.apache.logging.log4j.*;

import java.util.*;

public class MenuItemHelper {
    private static final Logger logger = LogManager.getLogger();
    private static MenuItemHelper menuItemHelper;

    public static MenuItemHelper initMenuItemHelper() {
        if (menuItemHelper == null) {
            menuItemHelper = new MenuItemHelper();
        }
        return menuItemHelper;
    }

    public boolean checkForMenuItemsPresence(CommonNetRevealPage commonNetRevealPage, Set<NrMenuItem> expectedMenuItems) {
        return findMissingItems(commonNetRevealPage, expectedMenuItems).isEmpty();
    }

    public boolean checkForMenuItemsAbsence(CommonNetRevealPage commonNetRevealPage, Set<NrMenuItem> notExpectedMenuItems) {
        return findUnexpectedItems(commonNetRevealPage, notExpectedMenuItems).isEmpty();
    }

    /**
     * Returns list of items that were EXPECTED to be present but are MISSING.
     */
    public List<String> findMissingItems(CommonNetRevealPage commonNetRevealPage, Set<NrMenuItem> expectedMenuItems) {
        List<String> missing = new ArrayList<>();
        for (var expectedMenuItem : expectedMenuItems) {
            boolean isCurrentPresent;
            if (expectedMenuItem.isSubmenu()) {
                isCurrentPresent = commonNetRevealPage.isSubmenuPresent(expectedMenuItem.name());
            } else {
                isCurrentPresent = commonNetRevealPage.isItemPresent(expectedMenuItem.name());
            }
            if (!isCurrentPresent) {
                logger.error("[MISSING - expected present] {}", expectedMenuItem.name());
                missing.add(expectedMenuItem.name());
            } else {
                logger.debug("[OK - present] {}", expectedMenuItem.name());
            }
        }
        return missing;
    }

    /**
     * Returns list of items that were EXPECTED to be absent but are PRESENT.
     */
    public List<String> findUnexpectedItems(CommonNetRevealPage commonNetRevealPage, Set<NrMenuItem> notExpectedMenuItems) {
        List<String> unexpected = new ArrayList<>();
        for (var expectedMenuItem : notExpectedMenuItems) {
            boolean isCurrentAbsent;
            if (expectedMenuItem.isSubmenu()) {
                isCurrentAbsent = !commonNetRevealPage.isSubmenuPresent(expectedMenuItem.name());
            } else {
                isCurrentAbsent = !commonNetRevealPage.isItemPresent(expectedMenuItem.name());
            }
            if (!isCurrentAbsent) {
                logger.error("[UNEXPECTED - should be absent] {}", expectedMenuItem.name());
                unexpected.add(expectedMenuItem.name());
            } else {
                logger.debug("[OK - absent] {}", expectedMenuItem.name());
            }
        }
        return unexpected;
    }
}
