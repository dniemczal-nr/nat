package com.netreveal.support.pages;

import com.google.common.collect.Sets;
import com.netreveal.pages.menuItems.administration.authorisation.OrganisationalUnitsPage;
import com.netreveal.support.CommonDataHolder;
import com.netreveal.support.glue.TypeConverter;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.util.List;

public class OrganisationalUnitsPageSupport {
    private static OrganisationalUnitsPageSupport organisationalUnitsPageSupport;
    private static final Logger logger = LogManager.getLogger();

    public static OrganisationalUnitsPageSupport getSupport(OrganisationalUnitsPage page) {
        if (organisationalUnitsPageSupport == null) {
            organisationalUnitsPageSupport = new OrganisationalUnitsPageSupport(page);
        }
        return organisationalUnitsPageSupport;
    }

    private OrganisationalUnitsPageSupport(OrganisationalUnitsPage organisationalUnitsPage) {
    }

    public void test(List<List<String>> orgunitsRows) {
        var orgunitsExpected = TypeConverter.twoDimStrListToOrgunitList(orgunitsRows);
        var orgunitsPresent = CommonDataHolder.getInstance().getOrgunits();
        var orgunitDifference = Sets.difference(orgunitsPresent, orgunitsExpected);
        if (!orgunitDifference.isEmpty()) {
            logger.error("Some difference between expected and actual orgunits found");
            logger.error(String.format("Actual: \n%s", orgunitsPresent));
            logger.error(String.format("Expected: \n%s", orgunitsExpected));
            logger.error(String.format("Difference: \n%s", orgunitDifference));
            throw new AssertionError("Orgunits in config differ from expected");
        }
    }
}
