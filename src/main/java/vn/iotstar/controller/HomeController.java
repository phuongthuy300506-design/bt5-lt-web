package vn.iotstar.controller;

import java.nio.file.Files;
import org.springframework.core.io.Resource;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import vn.iotstar.service.CategoryService;
import vn.iotstar.service.FileStorageService;
import vn.iotstar.service.UserService;

@Controller
public class HomeController {

    private final CategoryService categoryService;
    private final UserService userService;
    private final FileStorageService fileStorageService;

    public HomeController(CategoryService categoryService, UserService userService,
                          FileStorageService fileStorageService) {
        this.categoryService = categoryService;
        this.userService = userService;
        this.fileStorageService = fileStorageService;
    }

    @GetMapping({"/", "/home"})
    public String home(@RequestParam(required = false) String error, Model model) {
        if ("forbidden".equals(error)) {
            model.addAttribute("alert", "Bạn không có quyền truy cập khu vực Quản trị Admin (yêu cầu role Admin)!");
        }
        model.addAttribute("totalCategories", categoryService.countAll());
        model.addAttribute("totalUsers", userService.countAll());
        return "home";
    }

    @GetMapping("/profile")
    public String profile() {
        return "profile";
    }

    @GetMapping("/image")
    @ResponseBody
    public ResponseEntity<Resource> serveImage(@RequestParam("fname") String fname) {
        Resource resource = fileStorageService.loadImage(fname);
        if (resource == null || !resource.exists()) {
            return ResponseEntity.notFound().build();
        }
        MediaType mediaType = MediaType.IMAGE_PNG;
        try {
            String probed = Files.probeContentType(resource.getFile().toPath());
            if (probed != null) {
                mediaType = MediaType.parseMediaType(probed);
            }
        } catch (Exception ignored) {
        }
        return ResponseEntity.ok().contentType(mediaType).body(resource);
    }
}
