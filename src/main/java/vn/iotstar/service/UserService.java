package vn.iotstar.service;

import java.util.Optional;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import vn.iotstar.entity.User;
import vn.iotstar.repository.UserRepository;
import vn.iotstar.util.Constants;
import vn.iotstar.util.PasswordUtil;

@Service
public class UserService {

    private final UserRepository userRepository;

    public UserService(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    public Page<User> searchUsers(String keyword, Integer roleid, Integer status, Pageable pageable) {
        String normalized = keyword != null ? keyword.trim() : null;
        return userRepository.searchUsers(normalized, roleid, status, pageable);
    }

    public Optional<User> findById(Integer id) {
        return userRepository.findById(id);
    }

    public Optional<User> login(String usernameOrEmail, String rawPassword) {
        if (usernameOrEmail == null || rawPassword == null) {
            return Optional.empty();
        }
        String key = usernameOrEmail.trim();
        Optional<User> userOpt = userRepository.findByUsernameOrEmailIgnoreCase(key);
        if (userOpt.isPresent() && PasswordUtil.verify(rawPassword, userOpt.get().getPassword())) {
            return userOpt;
        }
        return Optional.empty();
    }

    public boolean existsByUsername(String username) {
        return username != null && userRepository.existsByUsernameIgnoreCase(username.trim());
    }

    public boolean existsByEmail(String email) {
        return email != null && userRepository.existsByEmailIgnoreCase(email.trim());
    }

    public boolean existsByUsernameExcludingId(String username, Integer id) {
        return username != null && userRepository.existsByUsernameIgnoreCaseAndIdNot(username.trim(), id);
    }

    public boolean existsByEmailExcludingId(String email, Integer id) {
        return email != null && userRepository.existsByEmailIgnoreCaseAndIdNot(email.trim(), id);
    }

    @Transactional
    public User register(User user) {
        user.setUsername(user.getUsername().trim());
        user.setEmail(user.getEmail().trim());
        user.setFullName(user.getFullName().trim());
        user.setPassword(PasswordUtil.hash(user.getPassword()));
        user.setRoleid(Constants.ROLE_USER);
        user.setStatus(Constants.STATUS_ACTIVE);
        return userRepository.save(user);
    }

    @Transactional
    public User saveFromAdmin(User user) {
        return userRepository.save(user);
    }

    @Transactional
    public void deleteById(Integer id) {
        userRepository.deleteById(id);
    }

    public long countAll() {
        return userRepository.count();
    }
}
