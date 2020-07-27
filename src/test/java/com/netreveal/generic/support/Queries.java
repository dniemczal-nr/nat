package com.netreveal.generic.support;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.io.InputStream;
import java.sql.SQLException;
import java.util.Properties;

public class Queries {

    protected static final Logger log = LoggerFactory.getLogger(Queries.class);
    private static Properties props = new Properties();

    public static Properties getQueries() throws SQLException,IOException {

        InputStream is = Queries.class.getClassLoader().getResourceAsStream("queries.properties");

        if (is == null){
            throw new SQLException("Unable to load property file: queries.propertie");
        } else {
            props.load(is);
        }

        is = Queries.class.getClassLoader().getResourceAsStream("project_queries.properties");

        if (is == null){
            log.info("File project_queries.properties was not found. Using only generic queries.");
        } else {
            props.load(is);
        }

        return props;
    }

    public static String getQuery(String query) throws SQLException, IOException{
        return getQueries().getProperty(query);
    }

}
