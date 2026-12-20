cat > ~/hurd.scm <<'EOF'
(use-modules (gnu) (gnu packages hurd) (gnu packages base) (srfi srfi-1))
(use-service-modules networking ssh)
(use-package-modules bootloaders)

(define (no-alsa packages)
  (remove (lambda (p)
            (member (package-name p)
                    '("alsa-lib" "alsa-utils" "alsa-plugins" "pulseaudio")))
          packages))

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

  (packages (no-alsa %base-packages))

  (services %base-services))
EOF

sed -i 's/(use-modules (gnu) (gnu packages hurd)/(use-modules (gnu) (gnu packages hurd) (guix packages)/' ~/hurd.scm
head -1 ~/hurd.scm