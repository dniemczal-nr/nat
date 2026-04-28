package com.netreveal.glue;

import com.netreveal.support.DatabaseDataHandler;
import io.cucumber.datatable.DataTable;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicBoolean;

public class BasePlatformSteps {
    private final Logger logger = LogManager.getLogger(this);
    ArrayList<String> actualParentChildPairs; // For both org unit hierarchy and domain hierarchy, as they have the
    // same structure of parent-child pairs
    private DatabaseDataHandler databaseDataHandler;

    @Then("I verify the roles configured")
    public void iVerifyTheRolesConfigured(DataTable dataTable) {
        String queryTemplate = """
                SELECT count(1) as PASSED from ROLES
                where name = '%s'
                and deleted <> 'Y'
                """;
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        AtomicBoolean passed = new AtomicBoolean(true);
        dataTable.asMaps().forEach(row -> {
            String roleName = row.get("Role Name");
            String query = String.format(queryTemplate, roleName);
            int count = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query,
                    "PASSED"));
            if (count == 1) {
                logger.info("Role with name %s exists in the database.".formatted(roleName));
            } else {
                passed.set(false);
                logger.error("Role with name %s does NOT exist in the database.".formatted(roleName));
            }
        });
        if (passed.get()) {
            logger.info("All roles from the data table exist in the database.");
        } else {
            logger.error("Some roles from the data table do NOT exist in the database.");
            throw new AssertionError("Role verification failed. Check logs for details.");
        }
    }

    @Then("I verify the org units contain")
    public void iVerifyTheOrgUnitsContain(DataTable dataTable) {
        String queryTemplate = """
                SELECT count(1) as PASSED from organization_units
                where ORGUNIT_CODE = '%s' and name = '%s'
                and deleted <> 'Y'
                """;
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        AtomicBoolean passed = new AtomicBoolean(true);
        dataTable.asMaps().forEach(row -> {
            String orgUnitCode = row.get("OrgUnit Code");
            String orgUnitName = row.get("Org Unit name");
            String query = String.format(queryTemplate, orgUnitCode, orgUnitName);
            int count = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query,
                    "PASSED"));
            if (count == 1) {
                logger.info("Org unit with code %s and name %s exists in the database.".formatted(orgUnitCode,
                        orgUnitName));
            } else {
                passed.set(false);
                logger.error("Org unit with code %s and name %s does NOT exist in the database.".formatted(orgUnitCode, orgUnitName));
            }
        });
        if (passed.get()) {
            logger.info("All org units from the data table exist in the database.");
        } else {
            logger.error("Some org units from the data table do NOT exist in the database.");
            throw new AssertionError("Org unit verification failed. Check logs for details.");
        }
    }

    @When("I read the org unit hierarchy")
    public void iReadTheOrgUnitHierarchy() {
        String query = """
                SELECT ou1.NAME AS parent_name, ou2.name AS child_name
                FROM ORGANIZATION_LINKS ol
                JOIN ORGANIZATION_UNITS ou1
                ON ol.parent_id = ou1.ID
                JOIN ORGANIZATION_UNITS ou2
                ON ol.CHILD_ID = ou2.id
                WHERE ou1.DELETED <> 'Y'
                AND ou2.deleted <> 'Y'
                """;
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        actualParentChildPairs = new ArrayList<>();
        try (ResultSet set = databaseDataHandler.executeQueryAndGetResultSet(query)) {
            // parsing db result into list of "parent name - child name" strings
            while (set.next()) {
                String parentName = set.getString("parent_name");
                String childName = set.getString("child_name");
                actualParentChildPairs.add(parentName + " - " + childName);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    @Then("I verify the org unit hierarchy contains")
    public void iVerifyTheOrgUnitHierarchyContains(DataTable dataTable) {
        AtomicBoolean failing = new AtomicBoolean(false);
        // each row in expected to be in db
        dataTable.asMaps().forEach(row -> {
            String expectedPair = row.get("parent name") + " - " + row.get("child name");
            if (actualParentChildPairs.contains(expectedPair)) {
                logger.info("Org unit hierarchy pair '%s' exists in the database.".formatted(expectedPair));
            } else {
                logger.error("Org unit hierarchy pair '%s' does NOT exist in the database.".formatted(expectedPair));
                failing.set(true);
            }
        });
        // each row in db to be in expected
        actualParentChildPairs.forEach(pair -> {
            boolean existsInExpected = dataTable.asMaps().stream().anyMatch(row -> {
                String expectedPair = row.get("parent name") + " - " + row.get("child name");
                return expectedPair.equals(pair);
            });

            if (!existsInExpected) {
                failing.set(true);
            }
            if (existsInExpected) {
                logger.info("Org unit hierarchy pair '%s' exists in the expected data table.".formatted(pair));
            } else {
                logger.error("Org unit hierarchy pair '%s' exists in DB but NOT in the expected data table.".formatted(pair));
            }
        });
        if (failing.get()) {
            logger.error("Org unit hierarchy verification failed. Check logs for details.");
            throw new AssertionError("Org unit hierarchy verification failed. Check logs for details.");
        } else {
            logger.info("Org unit hierarchy verification passed. All pairs from the data table exist in the database "
                        + "and all pairs from the database exist in the data table.");
        }
    }

    @Then("I verify the domains configured")
    public void iVerifyTheDomainsConfigured(DataTable dataTable) {
        String queryTemplate = """
                SELECT count(1) as PASSED from DOMAINS
                where name = '%s'
                and deleted <> 'Y'
                """;
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        AtomicBoolean passed = new AtomicBoolean(true);
        dataTable.asMaps().forEach(row -> {
            String domainName = row.get("Domain Name");
            String query = String.format(queryTemplate, domainName);
            int count = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query,
                    "PASSED"));
            if (count == 1) {
                logger.info("Domain with name %s exists in the database.".formatted(domainName));
            } else {
                passed.set(false);
                logger.error("Domain with name %s does NOT exist in the database.".formatted(domainName));
            }
        });
        if (passed.get()) {
            logger.info("All domains from the data table exist in the database.");
        } else {
            logger.error("Some domains from the data table do NOT exist in the database.");
            throw new AssertionError("Domain verification failed. Check logs for details.");
        }
    }

    @Then("I verify the domain hierarchy contains")
    public void iVerifyTheDomainHierarchyContains(DataTable dataTable) {
        AtomicBoolean failing = new AtomicBoolean(false);
        // each row in expected to be in db
        dataTable.asMaps().forEach(row -> {
            // if parent is null then we are only checking for existence of child domain without parent, so expected
            // pair is " - child name"
            String expectedPair;
            if (row.get("parent name") == null || row.get("parent name").isEmpty()) {
                expectedPair = " - " + row.get("child name");
            } else {
                expectedPair = row.get("parent name") + " - " + row.get("child name");
            }
            if (actualParentChildPairs.contains(expectedPair)) {
                logger.info("Domain hierarchy pair '%s' exists in the database.".formatted(expectedPair));
            } else {
                logger.error("Domain hierarchy pair '%s' does NOT exist in the database.".formatted(expectedPair));
                failing.set(true);
            }
        });
        // each row in db to be in expected
        actualParentChildPairs.forEach(pair -> {
            boolean existsInExpected = dataTable.asMaps().stream().anyMatch(row -> {
                String expectedPair;
                if (row.get("parent name") == null || row.get("parent name").isEmpty()) {
                    expectedPair = " - " + row.get("child name");
                } else {
                    expectedPair = row.get("parent name") + " - " + row.get("child name");
                }
                return expectedPair.equals(pair);
            });

            if (!existsInExpected) {
                failing.set(true);
            }
            if (existsInExpected) {
                logger.info("Domain hierarchy pair '%s' exists in the expected data table.".formatted(pair));
            } else {
                logger.error("Domain hierarchy pair '%s' exists in DB but NOT in the expected data table.".formatted(pair));
            }
        });
        if (failing.get()) {
            logger.error("Domain hierarchy verification failed. Check logs for details.");
            throw new AssertionError("Domain hierarchy verification failed. Check logs for details.");
        } else {
            logger.info("Domain hierarchy verification passed. All pairs from the data table exist in the database " + "and all pairs from the database exist in the data table.");
        }
    }

    @When("I read the domain hierarchy")
    public void iReadTheDomainHierarchy() {
        String query = """
                SELECT d1.name AS child_name, d1.code AS child_code,
                       d2.name AS parent_name, d2.code AS parent_code
                FROM domains d1
                LEFT JOIN domains d2
                  ON d1.parent_id = d2.id AND d2.deleted <> 'Y'
                WHERE d1.deleted <> 'Y'
                """;
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        actualParentChildPairs = new ArrayList<>();
        try (ResultSet set = databaseDataHandler.executeQueryAndGetResultSet(query)) {
            // parsing db result into list of "parent name - child name" strings
            while (set.next()) {
                String parentName = set.getString("parent_name");
                String childName = set.getString("child_name");
                if (parentName == null || parentName.isEmpty()) {
                    parentName = ""; // to have consistent format for pairs without parent, so it will be " - child
                    // name"
                }
                actualParentChildPairs.add(parentName + " - " + childName);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    @Then("I verify the following user groups exist")
    public void iVerifyTheFollowingUserGroupsExist(DataTable dataTable) {
        String queryTemplate = """
                SELECT count(1) as PASSED from GROUPS
                where name = '%s'
                and deleted <> 'Y'
                """;
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        AtomicBoolean passed = new AtomicBoolean(true);
        dataTable.asMaps().forEach(row -> {
            String groupName = row.get("Group");
            String query = String.format(queryTemplate, groupName);
            int count = Integer.parseInt(databaseDataHandler.executeSelectStatementAndGetSpecificColumn(query,
                    "PASSED"));
            if (count == 1) {
                logger.info("Group with name %s exists in the database.".formatted(groupName));
            } else {
                passed.set(false);
                logger.error("Group with name %s does NOT exist in the database.".formatted(groupName));
            }
        });
        if (passed.get()) {
            logger.info("All groups from the data table exist in the database.");
        } else {
            logger.error("Some groups from the data table do NOT exist in the database.");
            throw new AssertionError("Group verification failed. Check logs for details.");
        }
    }

    @Then("I verify the user groups configuration")
    public void iVerifyTheUserGroupsConfiguration(DataTable dataTable) {
        databaseDataHandler = DatabaseDataHandler.initDatabaseDataHandler();
        AtomicBoolean passed = new AtomicBoolean(true);
        dataTable.asMaps().forEach(row -> {
            String groupName = row.get("Group");
            String expectedRole = row.get("Role");
            String expectedDomain = row.get("Domain");
            String expectedOrgUnit = row.get("Organization Unit");
            String expectedEmail = row.get("Email");

            String query = """
                        SELECT g.name as group_name, d.name as domain_name, org.name as orgunit_name, r.name as role_name, g.email_address as email
                        FROM GROUPS g
                        LEFT JOIN grp_org_dom_role_relations rel ON rel.group_id = g.id
                        LEFT JOIN roles r ON rel.role_id = r.id
                        LEFT JOIN domains d ON rel.domain_id = d.id
                        LEFT JOIN organization_units org ON rel.organization_id = org.id
                        WHERE g.name = '%s' AND g.deleted <> 'Y'
                    """.formatted(groupName);
            try (ResultSet rs = databaseDataHandler.executeQueryAndGetResultSet(query)) {
                boolean found = false;
                while (rs.next()) {
                    String actualRole = rs.getString("role_name");
                    String actualDomain = rs.getString("domain_name");
                    String actualOrgUnit = rs.getString("orgunit_name");
                    String actualEmail = rs.getString("email");
                    logger.debug("""
                                 Checking group '%s' with role '%s', domain '%s', org unit '%s' and email '%s'
                                 against expected role '%s', domain '%s', org unit '%s' and email '%s'
                                 """.formatted(groupName, actualRole, actualDomain, actualOrgUnit, actualEmail, expectedRole,
                                         expectedDomain, expectedOrgUnit, expectedEmail));

                    boolean roleMatch =
                            expectedRole == null || expectedRole.isBlank() || expectedRole.equals(actualRole);
                    boolean domainMatch =
                            expectedDomain == null || expectedDomain.isBlank() || expectedDomain.equals(actualDomain);
                    boolean orgUnitMatch =
                            expectedOrgUnit == null || expectedOrgUnit.isBlank() || expectedOrgUnit.equals(actualOrgUnit);
                    boolean emailMatch =
                            expectedEmail == null || expectedEmail.isBlank() || expectedEmail.equals(actualEmail);

                    if (roleMatch && domainMatch && orgUnitMatch && emailMatch) {
                        found = true;
                        break;
                    }
                }
                if (!found) {
                    passed.set(false);
                    logger.error("Configuration mismatch for group: %s".formatted(groupName));
                }
            } catch (Exception e) {
                passed.set(false);
                logger.error("Error checking configuration for group: %s".formatted(groupName), e);
            }
        });
        if (passed.get()) {
            logger.info("All group configurations from the data table match the database.");
        } else {
            logger.error("Some group configurations from the data table do NOT match the database.");
            throw new AssertionError("Group configuration verification failed. Check logs for details.");
        }
    }
}
