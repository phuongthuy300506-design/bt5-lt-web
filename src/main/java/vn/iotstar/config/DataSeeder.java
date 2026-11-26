package vn.iotstar.config;

import java.time.LocalDate;
import java.util.List;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import vn.iotstar.entity.User;
import vn.iotstar.repository.UserRepository;
import vn.iotstar.util.Constants;
import vn.iotstar.util.PasswordUtil;

@Configuration
public class DataSeeder {

    @Bean
    CommandLineRunner seedDatabase(UserRepository userRepository) {
        return args -> {
            if (userRepository.count() == 0) {
                String defaultHash = PasswordUtil.hash("1234@a$");
                LocalDate today = LocalDate.now();
                List<User> seedUsers = List.of(
                        new User("admin@iotstar.vn", "admin", "Quản Trị Viên", defaultHash, null, Constants.ROLE_ADMIN, "0908617108", Constants.STATUS_ACTIVE, null, today),
                        new User("manager@iotstar.vn", "manager", "Trưởng Bộ Phận", defaultHash, null, Constants.ROLE_MANAGER, "0912345678", Constants.STATUS_ACTIVE, null, today),
                        new User("user@iotstar.vn", "user", "Nguyễn Văn An", defaultHash, null, Constants.ROLE_USER, "0987654321", Constants.STATUS_ACTIVE, null, today),
                        new User("thuy.le@hcmute.edu.vn", "lethuy", "Lê Phương Thùy", defaultHash, null, Constants.ROLE_USER, "0901234567", Constants.STATUS_ACTIVE, null, today),
                        new User("hung.nguyen@hcmute.edu.vn", "nguyenhung", "Nguyễn Mạnh Hùng", defaultHash, null, Constants.ROLE_USER, "0904567890", Constants.STATUS_LOCKED, null, today)
                );
                userRepository.saveAll(seedUsers);
            }
        };
    }
}
