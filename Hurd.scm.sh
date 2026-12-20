cat > ~/hurd.scm <<'EOF'
(use-modules (gnu) (gnu packages hurd))
(use-service-modules networking ssh)
(use-package-modules bootloaders)

(operating-system
  (host-name "t500-hurd")
  (timezone "Europe/London")
  (locale "en_GB.utf8")

  (kernel hurd)
  (firmware '())

  (bootloader (bootloader-configuration
               (bootloader grub-bootloader)
               (targets '("/dev/sdb"))))

  (file-systems (cons (file-system
                        (device (file-system-label "HURD-ROOT"))
                        (mount-point "/")
                        (type "ext2"))
                      %base-file-systems))

  (users (cons (user-account
                (name "gnu")
                (comment "GNU User")
                (group "users")
                (home-directory "/home/gnu")
                (supplementary-groups '("wheel" "netdev" "audio" "video")))
               %base-user-accounts))

  (packages %base-packages)

  (services %base-services))
EOF