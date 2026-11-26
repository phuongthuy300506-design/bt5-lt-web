<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
    </div>
</main>

<footer class="py-3 mt-auto border-top" style="background: rgba(10, 15, 29, 0.85); border-color: rgba(148, 163, 184, 0.15) !important;">
    <div class="container d-flex flex-wrap justify-content-between align-items-center gap-2 small text-secondary">
        <div class="d-flex align-items-center gap-2">
            <span class="badge bg-danger bg-opacity-25 text-danger border border-danger border-opacity-25">Spring Boot 4</span>
            <span><strong class="text-white">HCMUTE</strong> &bull; Bài Tập 5 Lập Trình Web (JSP/JSTL)</span>
        </div>
        <div>
            Thực hiện: <span class="text-white fw-semibold">Lê Phương Thùy</span> (24110058)
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    (function () {
        'use strict';
        const forms = document.querySelectorAll('.needs-validation');
        Array.from(forms).forEach(function (form) {
            form.addEventListener('submit', function (event) {
                if (!form.checkValidity()) {
                    event.preventDefault();
                    event.stopPropagation();
                }
                form.classList.add('was-validated');
            }, false);
        });
    })();

    function togglePasswordField(inputId, btn) {
        const input = document.getElementById(inputId);
        const icon = btn.querySelector('i');
        if (!input) return;
        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.remove('fa-eye');
            icon.classList.add('fa-eye-slash');
        } else {
            input.type = 'password';
            icon.classList.remove('fa-eye-slash');
            icon.classList.add('fa-eye');
        }
    }
</script>
</body>
</html>
