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
        boolean areAllPresent = true;
        for (var expectedMenuItem : expectedMenuItems) {
            boolean isCurrentPresent;
            if (expectedMenuItem.isSubmenu()) {
                isCurrentPresent = commonNetRevealPage.isSubmenuPresent(expectedMenuItem.name());
            } else {
                isCurrentPresent = commonNetRevealPage.isItemPresent(expectedMenuItem.name());
            }
            if (!isCurrentPresent) {
                logger.error("The expected element absent: " + expectedMenuItem.name());
                areAllPresent = false;
            } else {
                logger.info("The item: " + expectedMenuItem.name() + " is present and is submenu: " + expectedMenuItem.isSubmenu());
            }
        }
        return areAllPresent;
    }

    public boolean checkForMenuItemsAbsence(CommonNetRevealPage commonNetRevealPage, Set<NrMenuItem> notExpectedMenuItems) {
        boolean areAllAbsent = true;
        for (var expectedMenuItem : notExpectedMenuItems) {
            boolean isCurrentAbsent;
            if (expectedMenuItem.isSubmenu()) {
                isCurrentAbsent = !commonNetRevealPage.isSubmenuPresent(expectedMenuItem.name());
            } else {
                isCurrentAbsent = !commonNetRevealPage.isItemPresent(expectedMenuItem.name());
            }
            if (!isCurrentAbsent) {
                logger.error("The non-expected element present: " + expectedMenuItem.name());
                areAllAbsent = false;
            } else {
                logger.info("The item: " + expectedMenuItem.name() + " is absent and is submenu: " + expectedMenuItem.isSubmenu());
            }
        }
        return areAllAbsent;
    }
}
