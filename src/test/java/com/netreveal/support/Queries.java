package com.netreveal.support;

import org.apache.tika.io.IOUtils;

import java.io.IOException;
import java.io.InputStream;

import static com.util.Constants.sQueriesPath;

public class Queries {

    public static String getQuery(String name) {
        InputStream stream = null;
        try {
            stream = Queries.class.getResourceAsStream(sQueriesPath + name + ".sql");
            return IOUtils.toString(stream);
        } catch (IOException e) {
            throw new IllegalStateException(e);
        } finally {
            IOUtils.closeQuietly(stream);
        }
    }
}
