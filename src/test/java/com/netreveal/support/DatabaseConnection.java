package com.netreveal.support;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.sql.Connection;
import java.sql.SQLException;

import static com.util.Config.*;

public class DatabaseConnection {

    private static HikariConfig config = new HikariConfig();
    private static HikariDataSource ds;

    static {
        config.setJdbcUrl(getDBConnectString());
        config.setUsername(getDBUserName());
        config.setPassword(getDBPassword());
        ds = new HikariDataSource(config);
    }

    static Connection getConnection() throws SQLException {
        return ds.getConnection();
    }
}