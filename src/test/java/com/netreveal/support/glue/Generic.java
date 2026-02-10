package com.netreveal.support.glue;

import com.netreveal.support.Utils;
import com.netreveal.support.Waits;
import org.openqa.selenium.By;
import org.openqa.selenium.WebElement;

import java.util.List;

import static com.google.common.truth.Truth.assertThat;

public class Generic {
    private Utils utils;
    private Waits waits = new Waits();

    public Generic(Utils utils) {
        this.utils = utils;
    }

    public void iClickOnLinkInRowInFieldInSection(WebElement section, String fieldName, String rowNumber)
            throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        waits.waitForElementVisibility(By.xpath(xpathRows));
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpathRows)).get(finalRowNumber - 1);
        row.findElement(By.xpath(String.format(
                utils.getLocatorPropValue("XPATH_TABLE_COLUMN_CELL_LINK"), fieldName))).click();
    }

    public void iClickOnSelectRowCheckBoXInRowInSection(WebElement section, String rowNumber) throws Throwable {
        int finalRowNumber = utils.getRowNumber(rowNumber);
        String xpathRows = utils.getLocatorPropValue("XPATH_TABLE_ROWS");
        assertThat(section.findElements(By.xpath(xpathRows)).size()).isAtLeast(finalRowNumber);
        WebElement row = section.findElements(By.xpath(xpathRows)).get(finalRowNumber - 1);
        row.findElement(By.xpath(utils.getLocatorPropValue("XPATH_TABLE_ROW_CHECKBOX"))).click();
    }

    public boolean hasChildrenInStructure(List<List<String>> structureRows, String parentNode) {
        return structureRows.stream().anyMatch(row ->
            hasDirectChildInRow(row, parentNode) || hasSubsequentChildInRows(structureRows, parentNode, row));
    }

    private boolean hasDirectChildInRow(List<String> row, String parentNode) {
        // Check if parentNode appears in level 1 and there are level 2 entries
        if (row.size() > 1 && isNodeAtLevel(row, parentNode, 0) && hasNonEmptyLevel(row, 1)) {
            return true;
        }
        // Check if parentNode appears in level 2 and there are level 3 entries
        return row.size() > 2 && isNodeAtLevel(row, parentNode, 1) && hasNonEmptyLevel(row, 2);
    }

    private boolean hasSubsequentChildInRows(List<List<String>> structureRows, String parentNode, List<String> currentRow) {
        boolean foundParent = false;
        for (List<String> row : structureRows) {
            if (isNodeAtLevel(row, parentNode, 0)) {
                foundParent = true;
                continue;
            }
            if (foundParent && row.size() > 1 && isEmptyLevel(row, 0) && hasNonEmptyLevel(row, 1)) {
                return true;
            }
            if (foundParent && hasNonEmptyLevel(row, 0)) {
                break; // New parent started
            }
        }
        return false;
    }

    public void validateTreeNodeStructure(String containerLocator, List<List<String>> structureRows) {
        for (List<String> row : structureRows) {
            TreeNodeData nodeData = extractNodeData(row);

            if (!nodeData.level1.isEmpty()) {
                processLevel1Node(containerLocator, structureRows, nodeData);
            }

            if (!nodeData.level2.isEmpty() && !nodeData.level1.isEmpty()) {
                processLevel2Node(containerLocator, structureRows, nodeData);
            }

            if (!nodeData.level3.isEmpty() && !nodeData.level2.isEmpty()) {
                processLevel3Node(containerLocator, nodeData);
            }
        }
    }

    private void processLevel1Node(String containerLocator, List<List<String>> structureRows, TreeNodeData nodeData) {
        utils.validateTreeNode(containerLocator, nodeData.level1, 1, "Level 1");

        if (!nodeData.level2.isEmpty() || hasChildrenInStructure(structureRows, nodeData.level1)) {
            utils.validateExpandableTreeNode(containerLocator, nodeData.level1, 1);
        }
    }

    private void processLevel2Node(String containerLocator, List<List<String>> structureRows, TreeNodeData nodeData) {
        utils.validateTreeNode(containerLocator, nodeData.level2, 2, "Level 2");
        utils.validateTreeParentChildRelation(containerLocator, nodeData.level1, nodeData.level2, 2);

        if (!nodeData.level3.isEmpty() || hasChildrenInStructure(structureRows, nodeData.level2)) {
            utils.validateExpandableTreeNode(containerLocator, nodeData.level2, 2);
        }
    }

    private void processLevel3Node(String containerLocator, TreeNodeData nodeData) {
        utils.validateTreeNode(containerLocator, nodeData.level3, 3, "Level 3");
        utils.validateTreeParentChildRelation(containerLocator, nodeData.level2, nodeData.level3, 3);
    }

    private boolean isNodeAtLevel(List<String> row, String nodeText, int level) {
        return level < row.size() && row.get(level) != null && !row.get(level).trim().isEmpty() && row.get(level).trim().equals(nodeText);
    }

    private boolean hasNonEmptyLevel(List<String> row, int level) {
        return level < row.size() && row.get(level) != null && !row.get(level).trim().isEmpty();
    }

    private boolean isEmptyLevel(List<String> row, int level) {
        return level >= row.size() || row.get(level) == null || row.get(level).trim().isEmpty();
    }

    private TreeNodeData extractNodeData(List<String> row) {
        String level1 = row.get(0) != null ? row.get(0).trim() : "";
        String level2 = row.size() > 1 && row.get(1) != null ? row.get(1).trim() : "";
        String level3 = row.size() > 2 && row.get(2) != null ? row.get(2).trim() : "";
        return new TreeNodeData(level1, level2, level3);
    }

    private static class TreeNodeData {
        final String level1;
        final String level2;
        final String level3;

        TreeNodeData(String level1, String level2, String level3) {
            this.level1 = level1;
            this.level2 = level2;
            this.level3 = level3;
        }
    }
}
