cat > ~/hurd.scm <<'EOF'
(use-modules (gnu))
(use-service-modules networking ssh)
(use-package-modules bootloaders)

(operating-system
  (host-name "t500-hurd")
  (timezone "Europe/London")
  (locale "en_GB.utf8")

  (kernel hurd)
  (initrd (lambda (file-systems . rest)
            (apply hurd-initrd file-systems #:hurd hurd rest)))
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

  (packages (append (list) %base-packages))

  (services (append (list (service dhcp-client-service-type)
                          (service openssh-service-type))
                    %base-services)))
EOF
cat ~/hurd.scm