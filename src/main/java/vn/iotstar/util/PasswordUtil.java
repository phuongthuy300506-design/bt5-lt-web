package vn.iotstar.util;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public final class PasswordUtil {

    private PasswordUtil() {
    }

    /**
     * Bam mat khau bang thuat toan SHA-256.
     */
    public static String hash(String password) {
        if (password == null) {
            return null;
        }
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hashBytes = md.digest(password.getBytes(StandardCharsets.UTF_8));
            StringBuilder sb = new StringBuilder();
            for (byte b : hashBytes) {
                sb.append(String.format("%02x", b));
            }
            return sb.toString();
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("Khong the khoi tao thuat toan SHA-256", e);
        }
    }

    /**
     * Kiem tra mat khau nhap vao voi mat khau da luu (ho tro ca SHA-256 va plain-text du phong).
     */
    public static boolean verify(String rawPassword, String storedPassword) {
        if (rawPassword == null || storedPassword == null) {
            return false;
        }
        String hashedInput = hash(rawPassword);
        return hashedInput.equalsIgnoreCase(storedPassword) || rawPassword.equals(storedPassword);
    }
}
