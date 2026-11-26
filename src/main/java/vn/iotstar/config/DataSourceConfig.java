package vn.iotstar.config;

import java.sql.Connection;
import java.sql.DriverManager;
import javax.sql.DataSource;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.jdbc.DataSourceBuilder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class DataSourceConfig {

    private static final Logger log = LoggerFactory.getLogger(DataSourceConfig.class);

    @Value("${spring.datasource.url}")
    private String primaryUrl;

    @Value("${spring.datasource.username:sa}")
    private String primaryUsername;

    @Value("${spring.datasource.password:}")
    private String primaryPassword;

    @Value("${spring.datasource.driver-class-name:}")
    private String primaryDriver;

    @Bean
    public DataSource dataSource() {
        if (primaryUrl != null && primaryUrl.startsWith("jdbc:h2:")) {
            return buildDataSource(primaryDriver, primaryUrl, primaryUsername, primaryPassword);
        }

        if (canConnect(primaryUrl, primaryUsername, primaryPassword)) {
            log.info("Ket noi thanh cong toi CSDL chinh: {}", primaryUrl);
            return buildDataSource(primaryDriver, primaryUrl, primaryUsername, primaryPassword);
        }

        // Thu mat khau du phong cua giao trinh neu can
        if ("1234567@a$".equals(primaryPassword) && canConnect(primaryUrl, primaryUsername, "1234@a$")) {
            log.info("Ket noi thanh cong toi CSDL chinh voi mat khau du phong.");
            return buildDataSource(primaryDriver, primaryUrl, primaryUsername, "1234@a$");
        }

        String h2Url = "jdbc:h2:file:./data/webst2;DB_CLOSE_DELAY=-1;MODE=MSSQLServer";
        log.warn("CSDL SQL Server chua san sang, tu dong chuyen sang H2 database cuc bo: {}", h2Url);
        return buildDataSource("org.h2.Driver", h2Url, "sa", "");
    }

    private boolean canConnect(String url, String username, String password) {
        if (url == null || url.isBlank()) {
            return false;
        }
        try (Connection conn = DriverManager.getConnection(url, username, password)) {
            return conn.isValid(2);
        } catch (Exception ex) {
            log.debug("Khong the ket noi {}: {}", url, ex.getMessage());
            return false;
        }
    }

    private DataSource buildDataSource(String driver, String url, String username, String password) {
        DataSourceBuilder<?> builder = DataSourceBuilder.create()
                .url(url)
                .username(username)
                .password(password);
        if (driver != null && !driver.isBlank()) {
            builder.driverClassName(driver);
        }
        return builder.build();
    }
}
