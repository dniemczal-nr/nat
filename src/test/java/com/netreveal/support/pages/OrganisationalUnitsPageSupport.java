package com.netreveal.support.pages;

import com.google.common.collect.Sets;
import com.netreveal.pages.menuItems.administration.authorisation.OrganisationalUnitsPage;
import com.netreveal.support.glue.TypeConverter;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.List;

public class OrganisationalUnitsPageSupport {
    private static OrganisationalUnitsPageSupport organisationalUnitsPageSupport;
    private OrganisationalUnitsPage organisationalUnitsPage;
    private static final Logger logger = LogManager.getLogger();

    public static OrganisationalUnitsPageSupport getSupport(OrganisationalUnitsPage page) {
        if (organisationalUnitsPageSupport == null) {
            organisationalUnitsPageSupport = new OrganisationalUnitsPageSupport(page);
        }
        return organisationalUnitsPageSupport;
    }

    private OrganisationalUnitsPageSupport(OrganisationalUnitsPage organisationalUnitsPage) {
        this.organisationalUnitsPage = organisationalUnitsPage;
    }

    public void test(List<List<String>> orgunitsRows) {
        var orgunitsExpected = TypeConverter.twoDimStrListToOrgunitList(orgunitsRows);
        var orgunitsPresent = organisationalUnitsPage.getOrgunits();
        var orgunitDifference = Sets.difference(orgunitsPresent, orgunitsExpected);
        if (!orgunitDifference.isEmpty()) {
            logger.error("Some difference between expected and actual orgunits found");
            logger.error("Actual: \n%s".formatted(orgunitsPresent));
            logger.error("Expected: \n%s".formatted(orgunitsExpected));
            logger.error("Difference: \n%s".formatted(orgunitDifference));
            throw new AssertionError("Orgunits in config differ from expected");
        }
    }
}
