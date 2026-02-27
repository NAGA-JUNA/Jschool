<?php
/**
 * Admin Panel Footer
 * Minimal footer for admin pages — no public CTA, social links, or navigation.
 */
$_footerSchoolName = $schoolName ?? getSetting('school_name', 'JNV School');
?>

    </div><!-- /.main-content -->

    <!-- Admin Footer -->
    <footer class="admin-footer">
        <div class="container-fluid">
            <div class="d-flex justify-content-end align-items-center gap-3 flex-wrap text-end">
                <small>
                    &copy; <?= date('Y') ?> <?= htmlspecialchars($_footerSchoolName) ?> — Admin Panel
                </small>
                <small class="text-muted">
                    JSchool Management System v3.4 |
                    <a href="https://jnvtech.in" target="_blank" class="admin-footer-link">
                        jnvtech.in
                    </a>
                </small>
            </div>
        </div>
    </footer>

    <style>
    .admin-footer {
        padding: 1rem 1.5rem;
        margin-top: 2rem;
        border-top: 1px solid var(--border-color, #e5e7eb);
        background: var(--bg-card, #fff);
        color: var(--text-muted, #6b7280);
        font-size: 0.8rem;
    }

    .admin-footer-link {
        color: var(--text-muted, #6b7280);
        text-decoration: none;
        transition: color 0.2s ease;
    }

    .admin-footer-link:hover {
        color: #2563eb;
        text-decoration: underline;
    }
    </style>

    <!-- Bootstrap JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>