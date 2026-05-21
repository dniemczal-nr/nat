package com.netreveal.support.pages;

import com.netreveal.pages.*;
import com.netreveal.support.helperRecords.*;
import org.apache.logging.log4j.*;

import java.util.*;
import java.util.stream.Collectors;

public class MenuItemHelper {
    private static final Logger logger = LogManager.getLogger();
    private static MenuItemHelper menuItemHelper;

    public record MenuItemsSnapshot(Set<String> submenus, Set<String> items) {

        /** Returns {@code true} when the given full path exists as a leaf item. */
        public boolean hasItem(String path) {
            return items.contains(path);
        }

        /** Returns {@code true} when the given full path exists as a submenu node. */
        public boolean hasSubmenu(String path) {
            return submenus.contains(path);
        }
    }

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
     * Returns list of items that were EXPECTED to be present but are MISSING,
     * using a pre-captured {@link MenuItemsSnapshot} for O(1) in-memory lookups.
     */
    public List<String> findMissingItems(MenuItemsSnapshot snapshot, Set<NrMenuItem> expectedMenuItems) {
        return expectedMenuItems.stream()
                .filter(item -> {
                    boolean present = item.isSubmenu()
                            ? snapshot.hasSubmenu(item.name())
                            : snapshot.hasItem(item.name());
                    if (!present) {
                        logger.error("[MISSING - expected present] {}", item.name());
                    } else {
                        logger.debug("[OK - present] {}", item.name());
                    }
                    return !present;
                })
                .map(NrMenuItem::name)
                .collect(Collectors.toList());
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

    /**
     * Returns list of items that were EXPECTED to be absent but are PRESENT,
     * using a pre-captured {@link MenuItemsSnapshot} for O(1) in-memory lookups.
     */
    public List<String> findUnexpectedItems(MenuItemsSnapshot snapshot, Set<NrMenuItem> unexpectedMenuItems) {
        return unexpectedMenuItems.stream()
                .filter(item -> {
                    boolean present = item.isSubmenu()
                            ? snapshot.hasSubmenu(item.name())
                            : snapshot.hasItem(item.name());
                    if (present) {
                        logger.error("[UNEXPECTED - should be absent] {}", item.name());
                    } else {
                        logger.debug("[OK - absent] {}", item.name());
                    }
                    return present;
                })
                .map(NrMenuItem::name)
                .collect(Collectors.toList());
    }
}
