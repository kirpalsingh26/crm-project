package in.sp.main.util;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

public final class PasswordUtil {

	private static final PasswordEncoder ENCODER = new BCryptPasswordEncoder();

	private PasswordUtil() {
	}

	public static String hash(String rawPassword) {
		return ENCODER.encode(rawPassword);
	}

	public static boolean matches(String rawPassword, String storedPassword) {
		if (rawPassword == null || storedPassword == null) {
			return false;
		}
		if (isBcrypt(storedPassword)) {
			return ENCODER.matches(rawPassword, storedPassword);
		}
		return storedPassword.equals(rawPassword);
	}

	public static boolean needsRehash(String storedPassword) {
		return storedPassword != null && !isBcrypt(storedPassword);
	}

	private static boolean isBcrypt(String value) {
		return value.startsWith("$2a$") || value.startsWith("$2b$") || value.startsWith("$2y$");
	}
}
