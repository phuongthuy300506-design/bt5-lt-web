package vn.iotstar.config;

import java.time.LocalDate;
import java.util.List;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import vn.iotstar.entity.Category;
import vn.iotstar.entity.User;
import vn.iotstar.repository.CategoryRepository;
import vn.iotstar.repository.UserRepository;
import vn.iotstar.util.Constants;
import vn.iotstar.util.PasswordUtil;

@Configuration
public class DataSeeder {

    @Bean
    CommandLineRunner seedDatabase(UserRepository userRepository, CategoryRepository categoryRepository) {
        return args -> {
            if (userRepository.count() == 0) {
                String defaultHash = PasswordUtil.hash("1234@a$");
                LocalDate today = LocalDate.now();
                List<User> seedUsers = List.of(
                        new User("admin@iotstar.vn", "admin", "Quản Trị Viên", defaultHash, null, Constants.ROLE_ADMIN, "0908617108", Constants.STATUS_ACTIVE, null, today),
                        new User("manager@iotstar.vn", "manager", "Trưởng Bộ Phận", defaultHash, null, Constants.ROLE_MANAGER, "0912345678", Constants.STATUS_ACTIVE, null, today),
                        new User("user@iotstar.vn", "user", "Nguyễn Văn An", defaultHash, null, Constants.ROLE_USER, "0987654321", Constants.STATUS_ACTIVE, null, today),
                        new User("thuy.le@hcmute.edu.vn", "lethuy", "Lê Phương Thùy", defaultHash, null, Constants.ROLE_USER, "0901234567", Constants.STATUS_ACTIVE, null, today),
                        new User("minh.tran@hcmute.edu.vn", "tranminh", "Trần Quang Minh", defaultHash, null, Constants.ROLE_USER, "0902345678", Constants.STATUS_ACTIVE, null, today),
                        new User("hoa.pham@hcmute.edu.vn", "phamhoa", "Phạm Thị Hoa", defaultHash, null, Constants.ROLE_MANAGER, "0903456789", Constants.STATUS_ACTIVE, null, today),
                        new User("hung.nguyen@hcmute.edu.vn", "nguyenhung", "Nguyễn Mạnh Hùng", defaultHash, null, Constants.ROLE_USER, "0904567890", Constants.STATUS_LOCKED, null, today),
                        new User("lan.vo@hcmute.edu.vn", "volan", "Võ Ngọc Lan", defaultHash, null, Constants.ROLE_USER, "0905678901", Constants.STATUS_ACTIVE, null, today),
                        new User("duc.dang@hcmute.edu.vn", "dangduc", "Đặng Hữu Đức", defaultHash, null, Constants.ROLE_USER, "0906789012", Constants.STATUS_ACTIVE, null, today),
                        new User("vy.huynh@hcmute.edu.vn", "huynhvy", "Huỳnh Thảo Vy", defaultHash, null, Constants.ROLE_USER, "0907890123", Constants.STATUS_ACTIVE, null, today),
                        new User("khoa.bui@hcmute.edu.vn", "buikhoa", "Bùi Anh Khoa", defaultHash, null, Constants.ROLE_USER, "0908901234", Constants.STATUS_LOCKED, null, today),
                        new User("nhi.do@hcmute.edu.vn", "donhi", "Đỗ Tuyết Nhi", defaultHash, null, Constants.ROLE_ADMIN, "0909012345", Constants.STATUS_ACTIVE, null, today)
                );
                userRepository.saveAll(seedUsers);
            }

            if (categoryRepository.count() == 0) {
                List<Category> seedCategories = List.of(
                        new Category("Công nghệ & Lập trình", "https://placehold.co/120x80/0f172a/38bdf8?text=Java+Web", Constants.STATUS_ACTIVE),
                        new Category("Spring Boot 4 & Jakarta EE", "https://placehold.co/120x80/14532d/4ade80?text=Spring+4", Constants.STATUS_ACTIVE),
                        new Category("Điện thoại & Phụ kiện", "https://placehold.co/120x80/1e293b/f472b6?text=Mobile", Constants.STATUS_ACTIVE),
                        new Category("Laptop & Máy tính", "https://placehold.co/120x80/312e81/a5b4fc?text=Laptop", Constants.STATUS_ACTIVE),
                        new Category("Cơ sở dữ liệu SQL & NoSQL", "https://placehold.co/120x80/7c2d12/fdba74?text=Database", Constants.STATUS_ACTIVE),
                        new Category("Trí tuệ nhân tạo (AI)", "https://placehold.co/120x80/4c1d95/ddd6fe?text=AI+ML", Constants.STATUS_ACTIVE),
                        new Category("Thiết kế UI/UX & Frontend", "https://placehold.co/120x80/831843/fbcfe8?text=UI+UX", Constants.STATUS_ACTIVE),
                        new Category("An toàn thông tin & Bảo mật", "https://placehold.co/120x80/7f1d1d/fca5a5?text=Security", Constants.STATUS_ACTIVE),
                        new Category("Điện toán đám mây (Cloud)", "https://placehold.co/120x80/0c4a6e/7dd3fc?text=Cloud", Constants.STATUS_ACTIVE),
                        new Category("DevOps & CI/CD", "https://placehold.co/120x80/365314/bef264?text=DevOps", Constants.STATUS_ACTIVE),
                        new Category("Đời sống & Khoa học", "https://placehold.co/120x80/3f3f46/e4e4e7?text=Science", Constants.STATUS_LOCKED),
                        new Category("Khởi nghiệp & Kỹ năng mềm", "https://placehold.co/120x80/78350f/fde68a?text=Startup", Constants.STATUS_ACTIVE)
                );
                categoryRepository.saveAll(seedCategories);
            }
        };
    }
}
