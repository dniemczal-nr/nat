package com.netreveal.support.pages;

import com.netreveal.pages.*;
import com.netreveal.support.helperRecords.*;
import org.apache.logging.log4j.*;

import java.util.*;

public class MenuItemHelper {
    private static final Logger logger = LogManager.getLogger();
    private static MenuItemHelper menuItemHelper;
    private CommonNetRevealPage commonNetRevealPage;

    public static MenuItemHelper initMenuItemHelper() {
        if (menuItemHelper == null) {
            menuItemHelper = new MenuItemHelper();
        }
        return menuItemHelper;
    }

    public boolean checkForMenuItemsPresence(HashSet<NrMenuItem> expectedMenuItems) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        boolean areAllPresent = true;
        boolean isCurrentPresent;
        for (var expectedMenuItem : expectedMenuItems) {
            if (expectedMenuItem.isSubmenu()) {
                isCurrentPresent = commonNetRevealPage.isSubmenuPresent(expectedMenuItem.name());
            } else {
                isCurrentPresent = commonNetRevealPage.isItemPresent(expectedMenuItem.name());
            }
            areAllPresent = areAllPresent && isCurrentPresent;
            if (!isCurrentPresent) {
                logger.error("The expected element absent: " + expectedMenuItem.name());
            }
            logger.info("The item: " + expectedMenuItem.name() + "\nIs present:" + areAllPresent + "\nAnd is submenu: " + expectedMenuItem.isSubmenu());

        }
        return areAllPresent;
    }

    public boolean checkForMenuItemsAbsence(HashSet<NrMenuItem> notExpectedMenuItems) {
        commonNetRevealPage = CommonNetRevealPage.initCommonNetRevealPage();
        boolean areAllAbsent = true;
        boolean isCurrentAbsent;
        for (var expectedMenuItem : notExpectedMenuItems) {
            if (expectedMenuItem.isSubmenu()) {
                isCurrentAbsent = !commonNetRevealPage.isSubmenuPresent(expectedMenuItem.name());
            } else {
                isCurrentAbsent = !commonNetRevealPage.isItemPresent(expectedMenuItem.name());
            }
            areAllAbsent = areAllAbsent && isCurrentAbsent;
            if (!isCurrentAbsent) {
                logger.error("The non-expected element present: " + expectedMenuItem.name());
            }
            logger.info("The item: " + expectedMenuItem.name() + "\nIs present:" + areAllAbsent + "\nAnd is submenu: " + expectedMenuItem.isSubmenu());
        }
        return areAllAbsent;
    }
}
