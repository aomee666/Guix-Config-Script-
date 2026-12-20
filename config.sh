mkdir -p /mnt/etc
cat > /etc/config.scm <<'EOF'
(use-modules (gnu))
(use-service-modules desktop networking ssh xorg)
(use-package-modules bootloaders certs emacs fonts
                      freedesktop gnome linux package-management
                      suckless terminals version-control
                      video wm xorg)

(operating-system
  (host-name "t500")
  (timezone "Europe/London")
  (locale "en_GB.utf8")
  (keyboard-layout (keyboard-layout "gb"))
  (bootloader
    (bootloader-configuration
      (bootloader grub-bootloader)
      (targets (list "/dev/sda"))
      (keyboard-layout (keyboard-layout "gb"))))
  (kernel-arguments '("i915.modeset=1" "video=1280x800-32" "console=tty1"))
  (file-systems
    (cons (file-system
            (mount-point "/")
            (device (file-system-label "Guix"))
            (type "ext4"))
          %base-file-systems))
  (users
    (cons (user-account
            (name "user")
            (comment "User")
            (group "users")
            (home-directory "/home/user")
            (supplementary-groups '("wheel" "netdev" "audio" "video")))
          %base-user-accounts))
  (packages
    (append
      (map specification->package
        '("nss-certs" "git" "wget" "curl" "xf86-input-evdev"
          "xf86-input-libinput" "twm" "xterm" "xinit" "xorg-server"
          "cmatrix" "nano" "fastfetch" "emacs"))
      %base-packages))
  (services
    (append
      (list
        (service dhcpcd-service-type)
        (service slim-service-type
          (slim-configuration
            (xorg-configuration
              (xorg-configuration
                (modules (list xf86-input-libinput
                               xf86-input-evdev
                               xf86-video-intel))
                (drivers '("libinput" "intel" "modesetting")))))))
      (modify-services %base-services
        (console-font-service-type delete)
        (ntp-service-type delete)))))
EOF