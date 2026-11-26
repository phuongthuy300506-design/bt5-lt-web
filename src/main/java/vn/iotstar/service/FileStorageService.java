package vn.iotstar.service;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

@Service
public class FileStorageService {

    private final Path uploadRoot;

    public FileStorageService(@Value("${app.upload.dir:./uploads}") String uploadDir) {
        Path configured = Paths.get(uploadDir).toAbsolutePath().normalize();
        Path resolved = configured;
        try {
            Files.createDirectories(configured);
        } catch (IOException e) {
            resolved = Paths.get("./uploads").toAbsolutePath().normalize();
            try {
                Files.createDirectories(resolved);
            } catch (IOException ignored) {
            }
        }
        this.uploadRoot = resolved;
    }

    public String storeImage(MultipartFile file, String prefix) throws IOException {
        if (file == null || file.isEmpty()) {
            return null;
        }
        String original = file.getOriginalFilename();
        String safeName = original != null ? Paths.get(original).getFileName().toString() : "image.png";
        int dotIdx = safeName.lastIndexOf('.');
        String ext = dotIdx >= 0 ? safeName.substring(dotIdx).toLowerCase() : ".png";
        String storedName = prefix + "_" + System.currentTimeMillis() + ext;
        Path target = uploadRoot.resolve(storedName).normalize();
        if (!target.startsWith(uploadRoot)) {
            throw new IOException("Duong dan tap tin khong hop le");
        }
        Files.copy(file.getInputStream(), target, StandardCopyOption.REPLACE_EXISTING);
        return storedName;
    }

    public Resource loadImage(String filename) {
        if (filename == null || filename.isBlank()) {
            return null;
        }
        try {
            Path file = uploadRoot.resolve(filename).normalize();
            if (!file.startsWith(uploadRoot) || !Files.exists(file) || !Files.isRegularFile(file)) {
                return null;
            }
            return new UrlResource(file.toUri());
        } catch (Exception e) {
            return null;
        }
    }
}
