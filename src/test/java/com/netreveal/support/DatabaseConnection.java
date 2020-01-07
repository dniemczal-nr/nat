package com.netreveal.support;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.sql.Connection;
import java.sql.SQLException;

import static com.util.Config.*;

public class DatabaseConnection {

    private static HikariConfig config = new HikariConfig();
    private static HikariDataSource dataSource;

    static {
        config.setJdbcUrl(getDBConnectString());
        config.setUsername(getDBUserName());
        config.setPassword(getDBPassword());
        config.setDriverClassName("oracle.jdbc.OracleDriver");
        dataSource = new HikariDataSource(config);
    }

    static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }
}