mkdir -p /mnt/etc
cat > /mnt/etc/config.scm <<'EOF'
(use-modules (gnu))
(use-service-modules desktop networking ssh xorg)
(use-package-modules bootloaders)

(operating-system
  (host-name "t500")
  (timezone "Europe/London")
  (locale "en_GB.utf8")
  (keyboard-layout (keyboard-layout "gb"))
  (bootloader (bootloader-configuration
    (bootloader grub-bootloader)
    (targets (list "/dev/sda"))
    (keyboard-layout keyboard-layout)))
  (kernel-arguments '("nomodeset" "i915.modeset=0" "modprobe.blacklist=iwlwifi,iwldvm" "console=tty1"))
  (file-systems (cons (file-system
    (mount-point "/")
    (device (file-system-label "Guix"))
    (type "ext4"))
    %base-file-systems))
  (users (cons* (user-account
    (name "user")
    (comment "T500")
    (group "users")
    (home-directory "/home/user")
    (supplementary-groups '("wheel" "netdev" "audio" "video")))
    %base-user-accounts))
  (packages (append (list (specification->package "nss-certs"))
    %base-packages))
  (services (append (list (service dhcp-client-service-type)
                          (service openssh-service-type))
    %base-services)))
EOF