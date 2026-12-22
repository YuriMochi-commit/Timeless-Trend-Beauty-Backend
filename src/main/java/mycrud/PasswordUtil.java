package mycrud;

import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

/** PBKDF2 password hashing. Stored format: iterations$salt$hash (Base64). */
public final class PasswordUtil {
    private static final int ITERATIONS = 120_000;

    private PasswordUtil() { }

    public static String hash(String password) {
        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);
        return ITERATIONS + "$" + Base64.getEncoder().encodeToString(salt) + "$"
                + Base64.getEncoder().encodeToString(pbkdf2(password, salt, ITERATIONS));
    }

    public static boolean isHashed(String stored) {
        return stored != null && stored.matches("\\d+\\$[A-Za-z0-9+/=]+\\$[A-Za-z0-9+/=]+");
    }

    /** Accepts hashed values, and old plain-text rows so existing users can still log in once. */
    public static boolean verify(String password, String stored) {
        if (stored == null || password == null) return false;
        if (!isHashed(stored)) {
            return MessageDigest.isEqual(stored.getBytes(), password.getBytes());
        }
        String[] p = stored.split("\\$");
        byte[] actual = pbkdf2(password, Base64.getDecoder().decode(p[1]), Integer.parseInt(p[0]));
        return MessageDigest.isEqual(actual, Base64.getDecoder().decode(p[2]));
    }

    private static byte[] pbkdf2(String password, byte[] salt, int iterations) {
        try {
            PBEKeySpec spec = new PBEKeySpec(password.toCharArray(), salt, iterations, 256);
            return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(spec).getEncoded();
        } catch (GeneralSecurityException e) {
            throw new IllegalStateException(e);
        }
    }
}
