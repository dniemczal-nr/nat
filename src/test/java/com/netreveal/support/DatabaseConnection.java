package com.netreveal.support;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.sql.Connection;
import java.sql.SQLException;
import java.util.concurrent.TimeUnit;

import static com.util.Config.*;

public class DatabaseConnection {

    public static Connection connection;
    private static HikariConfig config = new HikariConfig();
    private static HikariDataSource dataSource;

    static {
        config.setConnectionTimeout(TimeUnit.MINUTES.toMillis(1));
        config.setJdbcUrl(getDBConnectString());
        config.setUsername(getDBUserName());
        config.setPassword(getDBPassword());
        config.setDriverClassName("oracle.jdbc.OracleDriver");
        config.setIdleTimeout(10000);
        dataSource = new HikariDataSource(config);
    }

    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }

    public static HikariDataSource getDataSource() {
        return dataSource;
    }

}