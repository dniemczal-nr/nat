package com.netreveal.support;

import com.google.common.collect.Sets;
import com.netreveal.support.glue.TypeConverter;
import com.netreveal.support.helperRecords.Group;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.sql.SQLException;
import java.util.HashSet;
import java.util.List;

public class GroupConfigurationSupport {
    private static final Logger logger = LogManager.getLogger();
    private static GroupConfigurationSupport groupConfigurationSupport;

    public static GroupConfigurationSupport getSupport() {
        if (groupConfigurationSupport == null) {
            groupConfigurationSupport = new GroupConfigurationSupport();
        }
        return groupConfigurationSupport;
    }

    public void test(List<List<String>> groupRows, String orgunit) {
        var rolesExpected = TypeConverter.twoDimStrListToGroupSet(groupRows);
        HashSet<Group> groups;
        try {
            groups = DatabaseDataHandler.initDatabaseDataHandler().getRolesFromResults(orgunit);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        var symDifference = Sets.symmetricDifference(groups, rolesExpected);
        if (!symDifference.isEmpty()) {
            logger.error("Some difference between expected and actual roles found");
            logger.error("Actual: \n%s".formatted(groups));
            logger.error("Expected: \n%s".formatted(rolesExpected));
            logger.error("Expected not present: \n%s".formatted(Sets.difference(rolesExpected, groups)));
            logger.error("Present not expected: \n%s".formatted(Sets.difference(groups, rolesExpected)));
            throw new AssertionError("Roles and groups in config differ from expected");
        }
    }
}
