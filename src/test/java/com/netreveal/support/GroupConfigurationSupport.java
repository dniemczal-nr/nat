package com.netreveal.support;

import com.google.common.collect.Sets;
import com.netreveal.support.glue.TypeConverter;
import com.netreveal.support.helperRecords.Role;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.sql.SQLException;
import java.util.HashSet;
import java.util.List;

public class GroupConfigurationSupport {
    private static GroupConfigurationSupport groupConfigurationSupport;
    private static final Logger logger = LogManager.getLogger();

    public static GroupConfigurationSupport getSupport() {
        if (groupConfigurationSupport == null) {
            groupConfigurationSupport = new GroupConfigurationSupport();
        }
        return groupConfigurationSupport;
    }

    public void test(List<List<String>> orgunitsRows) {
        var rolesExpected = TypeConverter.twoDimStrListToOrgunitList(orgunitsRows);
        HashSet<Role> roles;
        try {
            roles = DatabaseDataHandler.initDatabaseDataHandler().getRolesFromResults();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        var orgunitDifference = Sets.difference(roles, rolesExpected);
        if (!orgunitDifference.isEmpty()) {
            logger.error("Some difference between expected and actual roles found");
            logger.error("Actual: \n%s".formatted(roles));
            logger.error("Expected: \n%s".formatted(rolesExpected));
            logger.error("Difference: \n%s".formatted(orgunitDifference));
            throw new AssertionError("Roles and groups in config differ from expected");
        }
    }
}
