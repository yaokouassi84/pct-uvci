package ci.pct.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DbConnexion {

	private static final String DEFAULT_URL = "jdbc:mysql://localhost:3306/pct?useUnicode=true&characterEncoding=UTF-8&serverTimezone=UTC";
	private static final String DEFAULT_USER = "root";
	private static final String DEFAULT_PASSWORD = "";

	public static Connection getConnection() {
		try {
			return DriverManager.getConnection(getConfig("PCT_DB_URL", DEFAULT_URL), getConfig("PCT_DB_USER", DEFAULT_USER),
					getConfig("PCT_DB_PASSWORD", DEFAULT_PASSWORD));
		} catch (SQLException e) {
			throw new IllegalStateException("Impossible de se connecter a la base de donnees MySQL.", e);
		}
	}

	private static String getConfig(String key, String defaultValue) {
		String value = System.getProperty(key);
		if (value == null || value.isBlank()) {
			value = System.getenv(key);
		}
		return value == null || value.isBlank() ? defaultValue : value;
	}
}
